import 'package:flutter/services.dart';
import 'circuit_sound_service_io.dart'
    if (dart.library.js_interop) 'circuit_sound_service_web.dart' as platform_audio;

enum CircuitToneType {
  countdown, // 3 - 2 - 1 beep corto
  go, // Inicio de ejercicio / cambio a trabajo
  rest, // Inicio de descanso de 10s entre ejercicios
  finish, // Fin del circuito (fanfarria)
}

class CircuitSoundService {
  static final CircuitSoundService instance = CircuitSoundService._internal();
  CircuitSoundService._internal();

  bool soundEnabled = true;

  Future<void> play(CircuitToneType type) async {
    if (!soundEnabled) return;

    // Vibración háptica complementaria en teléfono
    switch (type) {
      case CircuitToneType.countdown:
        HapticFeedback.lightImpact();
        break;
      case CircuitToneType.rest:
        HapticFeedback.mediumImpact();
        break;
      case CircuitToneType.go:
      case CircuitToneType.finish:
        HapticFeedback.heavyImpact();
        break;
    }

    await platform_audio.playCircuitTone(type.name);
  }

  /// Mantiene la pantalla encendida (sin bloquearse ni apagarse) mientras corre un circuito
  Future<void> setKeepScreenOn(bool enabled) async {
    await platform_audio.setKeepScreenOn(enabled);
  }

  /// Abre el menú nativo de compartir en Android (WhatsApp, Telegram, Gmail, etc.).
  /// Devuelve false en plataformas sin hoja nativa (Windows/Web) para usar portapapeles.
  Future<bool> sharePlainText(String text, {String subject = 'Rutina IronPulse'}) async {
    return platform_audio.sharePlainText(text, subject);
  }
}
