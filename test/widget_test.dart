import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:ironpulse_fitness/data/exercise_catalog_seed.dart';
import 'package:ironpulse_fitness/models/fitness_models.dart';
import 'package:ironpulse_fitness/services/routine_share_service.dart';

void main() {
  test('RoutineDay effectiveBlocks wraps legacy exercises and preserves circuits', () {
    final circuit = RoutineBlock(
      name: 'Bloque C (EMOM)',
      blockType: 'emom',
      durationMinutes: 20,
      rounds: 5,
    );
    final day = RoutineDay(
      dayNumber: 1,
      dayName: 'Día 1: Tracción y Potencia Cardíaca',
      blocks: [circuit],
    );
    expect(day.effectiveBlocks.length, 1);
    expect(day.effectiveBlocks.first.isCircuit, isTrue);
    expect(day.effectiveBlocks.first.typeBadgeLabel, 'EMOM 20 MIN • 5 vueltas');
  });

  test('RoutineShareService parses WhatsApp wrapped shared routine message', () {
    final payload = {
      'v': 1,
      'n': 'Rutina Test Compartida',
      'desc': 'Fuerza + EMOM 10 min',
      'd': [
        {
          'dn': 1,
          'nm': 'Día 1: Potencia',
          'bl': [
            {
              'nm': 'Bloque A (EMOM)',
              'tp': 'emom',
              'dm': 10,
              'rd': 5,
              'ex': [
                {
                  'en': 'Hang Clean (Cargada Colgante)',
                  'mg': 'Cardio / Funcional',
                  'eq': 'Barra',
                  'mp': 'deadlift',
                  's': 1,
                  'r': 'Minuto 1',
                },
              ],
            },
          ],
        },
      ],
    };
    final token = base64UrlEncode(utf8.encode(jsonEncode(payload)))
        .replaceAll('=', '');
    // Simular mensaje completo pegado desde WhatsApp con saltos de línea
    final message =
        '🏋️ Rutina IronPulse: Rutina Test Compartida\n\n'
        'IRONPULSE_RUTINA_V1:${token.substring(0, 20)}\n${token.substring(20)}';

    final parsed = RoutineShareService.parseSharedRoutine(message);
    expect(parsed.name, 'Rutina Test Compartida');
    expect(parsed.days.length, 1);
    expect(parsed.totalBlocks, 1);
    expect(parsed.totalExercises, 1);
    expect(parsed.days.first.blocks.first.blockType, 'emom');
    expect(parsed.days.first.blocks.first.durationMinutes, 10);
  });

  test('ExerciseCatalogSeed includes 136 exercises and 85 local studio WebPs', () {
    final all = ExerciseCatalogSeed.initialExercises;
    expect(all.length, 136);
    final localWebps = all
        .where((e) => (e.externalMediaUrl ?? '').startsWith('assets/webp/'))
        .length;
    expect(localWebps, 85);
  });
}
