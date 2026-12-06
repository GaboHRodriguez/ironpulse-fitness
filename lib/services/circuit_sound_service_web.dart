import 'dart:js_interop';

@JS('ironPulsePlayTone')
external void _ironPulsePlayTone(JSString type);

@JS('ironPulseKeepScreenOn')
external void _ironPulseKeepScreenOn(JSBoolean enabled);

Future<void> playCircuitTone(String type) async {
  try {
    _ironPulsePlayTone(type.toJS);
  } catch (_) {}
}

Future<void> setKeepScreenOn(bool enabled) async {
  try {
    _ironPulseKeepScreenOn(enabled.toJS);
  } catch (_) {}
}

Future<bool> sharePlainText(String text, String subject) async {
  return false;
}
