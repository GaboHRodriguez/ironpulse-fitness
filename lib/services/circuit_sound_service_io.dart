import 'dart:io';
import 'package:flutter/services.dart';

const MethodChannel _channel = MethodChannel('ironpulse/circuit_audio');

Future<void> playCircuitTone(String type) async {
  try {
    if (Platform.isAndroid) {
      await _channel.invokeMethod('playTone', {'type': type});
    } else {
      await SystemSound.play(SystemSoundType.alert);
    }
  } catch (_) {
    try {
      await SystemSound.play(SystemSoundType.alert);
    } catch (_) {}
  }
}

Future<void> setKeepScreenOn(bool enabled) async {
  try {
    if (Platform.isAndroid) {
      await _channel.invokeMethod('setKeepScreenOn', {'enabled': enabled});
    }
  } catch (_) {}
}

Future<bool> sharePlainText(String text, String subject) async {
  try {
    if (Platform.isAndroid) {
      final res = await _channel.invokeMethod<bool>(
        'shareText',
        {'text': text, 'subject': subject},
      );
      return res == true;
    }
  } catch (_) {}
  return false;
}
