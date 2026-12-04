import 'dart:isolate';
import 'package:code_assets/code_assets.dart';
import 'package:hooks/hooks.dart';
import 'package:native_toolchain_c/native_toolchain_c.dart';

void main(List<String> args) => build(args, (input, output) async {
  if (!input.config.buildCodeAssets) return;
  final os = input.config.code.targetOS;
  if (os != OS.android && os != OS.iOS) return;
  final ort = await Isolate.resolvePackageUri(
    Uri.parse('package:onnxruntime_plus/onnxruntime_plus.dart'),
  );
  final headers = ort!.resolve('../src/onnxruntime/');
  await CBuilder.library(
    name: 'sonarpad_libra',
    assetName: 'tts/libra_native.dart',
    language: Language.cpp,
    std: 'c++17',
    includes: [headers.toFilePath()],
    sources: ['native/libra.cpp'],
  ).run(input: input, output: output);
});
