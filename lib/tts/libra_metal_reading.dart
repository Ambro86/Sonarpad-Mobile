import 'dart:io';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../utils/app_logger.dart';
import 'libra_model.dart';

class LibraMetalReading {
  static const channel = MethodChannel('sonarpad/libra_metal_probe');
  static const testedKey = 'libra_metal_fp32_v1_tested';
  static const enabledKey = 'libra_metal_fp32_v1_enabled';

  static Future<Map<String, dynamic>> compare(String path) async {
    channel.setMethodCallHandler((call) async {
      if (call.method == 'stage') {
        await AppLogger.log('[Libra] Metal comparison: ${call.arguments}');
      }
    });
    await AppLogger.log('[Libra] Starting CPU/Metal comparison');
    final response = await channel.invokeMapMethod<String, dynamic>(
      'compare',
      path,
    );
    if (response == null) throw StateError('Missing Metal comparison result');
    if (response['failure'] case final String reason) throw StateError(reason);
    return response;
  }

  // One snapshot per reading. Function addresses only live in this process.
  static Future<List<int>?> callbacks() async {
    if (!Platform.isIOS) return null;
    final prefs = await SharedPreferences.getInstance();
    if (prefs.getBool(enabledKey) != true) return null;
    try {
      final dir = await LibraModel.directory();
      const name = 'predictor-metal-v1.onnx';
      final graph = File('${dir.path}/$name');
      if (!await graph.exists()) {
        final data = await rootBundle.load('assets/models/libra/$name');
        final temp = File(
          '${graph.path}.${DateTime.now().microsecondsSinceEpoch}.tmp',
        );
        try {
          await temp.writeAsBytes(
            data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes),
            flush: true,
          );
          await temp.rename(graph.path);
        } finally {
          if (await temp.exists()) await temp.delete();
        }
      }
      final pointers = await channel.invokeListMethod<int>('callbacks');
      if (pointers == null || pointers.length != 3 || pointers.contains(0)) {
        throw StateError('Missing Metal callbacks');
      }
      return pointers;
    } catch (e) {
      await AppLogger.log('[Libra] Metal unavailable, reading with CPU: $e');
      return null;
    }
  }
}
