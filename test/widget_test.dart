import 'package:flutter_test/flutter_test.dart';
import 'package:ironpulse_fitness/models/fitness_models.dart';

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
}
