// Mobile inference for the pinned Libra graphs. Use the same ONNX Runtime
// instance as onnxruntime_plus (also used by Sonarpad's speaker segmentation).
#define ORT_API_MANUAL_INIT
#include "onnxruntime_cxx_api.h"
#include <algorithm>
#include <array>
#include <chrono>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <functional>
#include <fstream>
#include <mutex>
#include <numeric>
#include <stdexcept>
#include <string>
#include <unistd.h>
#include <vector>

namespace {
using Values = std::vector<Ort::Value>;
using Shape = std::vector<int64_t>;
using Ids = std::vector<int64_t>;
constexpr int groups = 16, eos = 2150, block = 8, rate = 24000;

struct Graph {
  Ort::Session session;
  std::vector<std::string> input, output;
  std::vector<const char *> in, out;
  Graph(Ort::Env &env, const std::string &path,
        const Ort::SessionOptions &options)
      : session(env, path.c_str(), options) {
    Ort::AllocatorWithDefaultOptions allocator;
    for (size_t i = 0; i < session.GetInputCount(); ++i)
      input.emplace_back(session.GetInputNameAllocated(i, allocator).get());
    for (size_t i = 0; i < session.GetOutputCount(); ++i)
      output.emplace_back(session.GetOutputNameAllocated(i, allocator).get());
    for (const auto &name : input)
      in.push_back(name.c_str());
    for (const auto &name : output)
      out.push_back(name.c_str());
  }
  Values run(const Values &inputValues) {
    return session.Run(Ort::RunOptions{nullptr}, in.data(), inputValues.data(),
                       inputValues.size(), out.data(), out.size());
  }
};

template <typename T>
Ort::Value tensor(const Shape &shape, const T *data = nullptr) {
  Ort::AllocatorWithDefaultOptions allocator;
  auto value =
      Ort::Value::CreateTensor<T>(allocator, shape.data(), shape.size());
  const size_t count = std::accumulate(shape.begin(), shape.end(), size_t{1},
                                       std::multiplies<size_t>());
  if (count) {
    auto dest = value.template GetTensorMutableData<T>();
    if (data)
      std::copy_n(data, count, dest);
    else
      std::fill_n(dest, count, T{});
  }
  return value;
}

uint32_t mix(uint32_t h) {
  h = (h ^ (h >> 16)) * 0x85ebca6bu;
  h = (h ^ (h >> 13)) * 0xc2b2ae35u;
  return h ^ (h >> 16);
}

// Reference counter-based Gumbel sampling with top-k = 50 and temperature = .5.
int sample(const Ort::Value &logits, uint32_t seed, int frame, int group,
           const std::vector<bool> &seen) {
  const auto *x = logits.GetTensorData<float>();
  const int count =
      static_cast<int>(logits.GetTensorTypeAndShapeInfo().GetElementCount());
  auto score = [&](int i) {
    float v = x[i];
    if (group == 0 && i >= 2048 && (i != eos || frame < 2))
      return -INFINITY;
    if (group == 0 && seen[i])
      v = v < 0 ? v * 1.05f : v / 1.05f;
    return v * 2.f;
  };
  std::vector<float> scores(count);
  for (int i = 0; i < count; ++i)
    scores[i] = score(i);
  auto ranked = scores;
  std::nth_element(ranked.begin(), ranked.end() - 50, ranked.end());
  const float cutoff = ranked[count - 50];
  const uint32_t h =
      mix(seed * 0x9e3779b1u + frame * 0x85ebca77u + group * 0xc2b2ae3du);
  float best = -INFINITY;
  int id = 0;
  for (int i = 0; i < count; ++i) {
    if (scores[i] < cutoff)
      continue;
    const uint32_t hash =
        mix(mix(h ^ (uint32_t(i) * 0x27d4eb2fu)) + 0x6a09e667u);
    const float u = (float(hash >> 8) + .5f) / 16777216.f;
    const float noisy = scores[i] - std::log(-std::log(u));
    if (noisy > best) {
      best = noisy;
      id = i;
    }
  }
  return id;
}

using PcmCallback = void (*)(const int16_t *, int, int64_t);
struct Model {
  Ort::Env env{ORT_LOGGING_LEVEL_WARNING, "Libra"};
  enum class Stage { Talker, Predictor, Decoder };
  static Ort::SessionOptions options(int threads, Stage stage) {
    Ort::SessionOptions o;
    o.SetIntraOpNumThreads(threads);
    o.SetInterOpNumThreads(1);
    // Both the predictor (16 steps) and decoder (up to 8 frames) have
    // bounded working sets. The talker's cache grows with the utterance.
    if (stage == Stage::Talker)
      o.DisableCpuMemArena();
    o.DisableMemPattern();
    // Let workers poll briefly between successive matrix operations.
    o.AddConfigEntry("session.intra_op.allow_spinning", "1");
    // Only one session runs at a time. Stop its workers polling when Run
    // returns so they do not compete with the next stage.
    o.AddConfigEntry("session.force_spinning_stop", "1");
    o.SetGraphOptimizationLevel(ORT_ENABLE_ALL);
    return o;
  }
  Graph talker, predictor, decoder;
  // The Predictor takes four FP32 table views per codebook. Their backing
  // storage is shared read-only by all concurrent utterances.
  static constexpr size_t tables = groups - 1;
  static constexpr size_t embeddingSize = tables * 2048 * 128;
  static constexpr size_t headVSize = tables * 1024 * 128;
  std::vector<float> slices;
  Ort::MemoryInfo sliceInfo = Ort::MemoryInfo::CreateCpu(OrtArenaAllocator, OrtMemTypeDefault);
  Ort::Value slice(size_t offset, int index, int64_t rows, int64_t cols) {
    const size_t count = rows * cols;
    const int64_t shape[] = {rows, cols};
    return Ort::Value::CreateTensor<float>(sliceInfo, slices.data() + offset + count * index,
                                           count, shape, 2);
  }
  Model(const std::string &dir, int threads)
      : talker(env, dir + "/talker.onnx", options(threads, Stage::Talker)),
        predictor(env, dir + "/predictor.onnx",
                  options(threads, Stage::Predictor)),
        decoder(env, dir + "/decoder.onnx", options(threads, Stage::Decoder)),
        slices(3 * embeddingSize + headVSize) {
    if (predictor.in.size() != 8)
      throw std::runtime_error("Unexpected Libra Predictor inputs");
    std::ifstream input(dir + "/slices.bin", std::ios::binary);
    if (!input.read(reinterpret_cast<char *>(slices.data()), slices.size() * sizeof(float)))
      throw std::runtime_error("Incomplete Libra Predictor tables");
  }

  std::vector<int16_t> render(const int64_t *text, int length, int voice, int language,
              int limit, uint32_t seed, bool requireEnd, const char *cancel, int64_t *firstPcmUs, PcmCallback notify) {
    std::vector<int16_t> pcm;
    if (firstPcmUs) *firstPcmUs = 0;
    // <im_start> assistant newline + control slots + user text + two end slots.
    Ids ids{151644, 77091, 198, 151671, 151671, 151671, 151671, 151671, 151672};
    ids.insert(ids.end(), text, text + length);
    ids.insert(ids.end(), {151673, 151671});
    Ids codec{0, 0, 0, 2154, 2156, language, 2157, voice, 2148};
    codec.insert(codec.end(), length + 1, 2148);
    codec.push_back(2149);
    int64_t n = ids.size();
    std::vector<float> mask(n, 1.f), cmask(n, 1.f);
    std::fill_n(cmask.begin(), 3, 0.f);
    Values prompt;
    prompt.push_back(tensor<int64_t>({1, n}, ids.data()));
    prompt.push_back(tensor<float>({1, n}, mask.data()));
    prompt.push_back(tensor<int64_t>({1, n}, codec.data()));
    prompt.push_back(tensor<float>({1, n}, cmask.data()));
    prompt.push_back(tensor<int64_t>({1, 0, groups}));
    for (int i = 0; i < 2; ++i)
      prompt.push_back(tensor<float>({14, 1, 8, 0, 128}));
    auto last = talker.run(prompt);
    Values state;
    for (size_t i = 2; i < decoder.in.size(); ++i)
      state.push_back(tensor<float>(decoder.session.GetInputTypeInfo(i)
                                        .GetTensorTypeAndShapeInfo()
                                        .GetShape()));
    std::vector<bool> seen(3072);
    Ids pending;
    int64_t position = 0;
    size_t scanned = 0, delivered = 0;
    auto decode = [&] {
      const int64_t frames = pending.size() / groups;
      if (!frames)
        return;
      Values in;
      in.push_back(tensor<int64_t>({1, frames, groups}, pending.data()));
      in.push_back(tensor<int64_t>({1}, &position));
      for (auto &s : state)
        in.push_back(std::move(s));
      auto result = decoder.run(in);
      const auto samples =
          result[0].GetTensorTypeAndShapeInfo().GetElementCount();
      const float *audio = result[0].GetTensorData<float>();
      for (size_t i = 0; i < samples; ++i) {
        if (!std::isfinite(audio[i]))
          throw std::runtime_error("Invalid Libra audio");
        pcm.push_back(
            static_cast<int16_t>(std::clamp(audio[i], -1.f, 1.f) * 32767.f));
      }
      if (firstPcmUs && !*firstPcmUs && samples > 0) {
        *firstPcmUs = std::chrono::duration_cast<std::chrono::microseconds>(
            std::chrono::system_clock::now().time_since_epoch()).count();
      }
      if (notify && samples > 0) {
        // Keep the unconfirmed quiet tail until the final trim. A following
        // voiced window releases any intervening natural pause unchanged.
        size_t safe = delivered;
        while (scanned + 1920 <= pcm.size()) {
          double energy = 0;
          for (size_t j = scanned; j < scanned + 1920; ++j)
            energy += double(pcm[j]) * pcm[j];
          scanned += 1920;
          if (energy > 2 * 1920 * 1e-5 * 32767 * 32767) safe = scanned;
        }
        if (safe > delivered || position == 0) {
          notify(pcm.data() + delivered, static_cast<int>(safe - delivered), *firstPcmUs);
          delivered = safe;
        }
      }
      for (size_t i = 0; i < state.size(); ++i)
        state[i] = std::move(result[i + 1]);
      pending.clear();
      position += frames;
    };
    for (int f = 0; f < limit; ++f) {
      if (access(cancel, F_OK) == 0)
        throw std::runtime_error("AUDIO_DESCRIPTION_CANCELLED");
      int64_t code = sample(last[1], seed, f, 0, seen);
      if (code == eos)
        break;
      if (requireEnd && f + 1 == limit)
        throw std::runtime_error("LIBRA_AUDIOBOOK_SENTENCE_TOO_LONG");
      seen[code] = true;
      std::array<int64_t, groups> codes{code};
      Values pred;
      pred.push_back(std::move(last[0]));
      pred.push_back(tensor<int64_t>({1}, &code));
      for (int i = 0; i < 2; ++i)
        pred.push_back(tensor<float>({5, 1, 8, 0, 128}));
      for (int g = 0; g < groups; ++g) {
        const int emb = std::max(0, g - 2), head = std::max(0, g - 1);
        pred.push_back(slice(0, emb, 2048, 128));
        pred.push_back(slice(embeddingSize, emb, 128, 2048));
        pred.push_back(slice(2 * embeddingSize, head, 1024, 128));
        pred.push_back(slice(2 * embeddingSize + headVSize, head, 128, 2048));
        auto r = predictor.run(pred);
        pred.erase(pred.begin() + 4, pred.end());
        if (g > 0)
          codes[g] = code = sample(r[0], seed, f, g, seen);
        *pred[1].GetTensorMutableData<int64_t>() = code;
        pred[2] = std::move(r[1]);
        pred[3] = std::move(r[2]);
      }
      pending.insert(pending.end(), codes.begin(), codes.end());
      if (pending.size() == groups * block)
        decode();
      Values next;
      next.push_back(tensor<int64_t>({1, 0}));
      next.push_back(tensor<float>({1, 0}));
      next.push_back(tensor<int64_t>({1, 0}));
      next.push_back(tensor<float>({1, 0}));
      next.push_back(tensor<int64_t>({1, 1, groups}, codes.data()));
      next.push_back(std::move(last[2]));
      next.push_back(std::move(last[3]));
      last = talker.run(next);
    }
    decode();
    if (pcm.empty())
      throw std::runtime_error("Libra returned empty audio");
    // Trim prolonged trailing silence while keeping a natural sentence ending.
    size_t end = pcm.size();
    while (end >= 1920) {
      double energy = 0;
      for (size_t i = end - 1920; i < end; ++i)
        energy += double(pcm[i]) * pcm[i];
      if (energy / 1920 > 1e-5 * 32767 * 32767)
        break;
      end -= 1920;
    }
    if (end && pcm.size() - end >= size_t(3.5 * rate))
      pcm.resize(end + size_t(.35 * rate));
    return pcm;
  }
};
} // namespace
#define EXPORT extern "C" __attribute__((visibility("default"), used))
EXPORT Model *libra_open(const OrtApi *api, const char *dir, int threads,
                         char *error) {
  try {
    static std::once_flag initialized;
    std::call_once(initialized, [api] { Ort::InitApi(api); });
    return new Model(dir, threads);
  } catch (const std::exception &e) {
    std::snprintf(error, 1024, "%s", e.what());
    return nullptr;
  }
}
EXPORT void libra_close(Model *model) { delete model; }
EXPORT int libra_render(Model *model, const int64_t *ids, int count, int voice,
                        int language, int limit, int seed, int requireEnd, const char *cancel,
                        const int16_t **out, int64_t *firstPcmUs, PcmCallback notify, char *error) {
  try {
    const auto pcm = model->render(ids, count, voice, language, limit, seed, requireEnd != 0, cancel, firstPcmUs, notify);
    // Each concurrent caller owns its returned PCM and frees it after writing.
    auto *audio = static_cast<int16_t *>(std::malloc(pcm.size() * sizeof(int16_t)));
    if (!audio) throw std::bad_alloc();
    std::copy(pcm.begin(), pcm.end(), audio);
    *out = audio;
    return static_cast<int>(pcm.size());
  } catch (const std::exception &e) {
    std::snprintf(error, 1024, "%s", e.what());
    return -1;
  }
}
