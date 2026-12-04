"""Repackage the pinned Libra FP32 weights for memory-mapped mobile inference."""
import argparse
import shutil
import zipfile
from pathlib import Path

import onnx
from onnx.external_data_helper import set_external_data


def prepare(source, destination):
    destination.mkdir(parents=True, exist_ok=False)
    for name in ("config.json", "tokenizer.json", "LICENSE", "SOURCE.txt"):
        shutil.copyfile(source / name, destination / name)
    for name in ("talker", "predictor", "decoder"):
        model = onnx.load(source / "onnx" / f"{name}.onnx")
        weights_name = f"{name}.weights"
        with (destination / weights_name).open("wb") as weights:
            for tensor in model.graph.initializer:
                if len(tensor.raw_data) < 4096:
                    continue
                offset = (weights.tell() + 16383) // 16384 * 16384
                weights.seek(offset)
                size = weights.write(tensor.raw_data)
                set_external_data(tensor, weights_name, offset, size)
                tensor.ClearField("raw_data")
        (destination / f"{name}.onnx").write_bytes(model.SerializeToString())
        del model
    with zipfile.ZipFile(destination.with_suffix(".zip"), "x",
                         zipfile.ZIP_DEFLATED, compresslevel=5) as archive:
        for path in sorted(destination.iterdir()):
            archive.write(path, path.name)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", type=Path)
    parser.add_argument("destination", type=Path)
    args = parser.parse_args()
    prepare(args.source, args.destination)
