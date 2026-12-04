import 'dart:js_interop';

@JS('ironPulsePlayTone')
external void _ironPulsePlayTone(JSString type);

Future<void> playCircuitTone(String type) async {
  try {
    _ironPulsePlayTone(type.toJS);
  } catch (_) {}
}
