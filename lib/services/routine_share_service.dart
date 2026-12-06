import 'dart:convert';
import '../models/fitness_models.dart';
import 'database_service.dart';

class SharedExercisePayload {
  final String name;
  final String muscleGroup;
  final String equipment;
  final String movementPattern;
  final int targetSets;
  final String targetReps;
  final String? notes;

  const SharedExercisePayload({
    required this.name,
    required this.muscleGroup,
    required this.equipment,
    required this.movementPattern,
    required this.targetSets,
    required this.targetReps,
    this.notes,
  });

  Map<String, dynamic> toCompactMap() => {
        'en': name,
        'mg': muscleGroup,
        'eq': equipment,
        'mp': movementPattern,
        's': targetSets,
        'r': targetReps,
        if (notes != null && notes!.trim().isNotEmpty) 'nt': notes!.trim(),
      };

  factory SharedExercisePayload.fromCompactMap(Map<String, dynamic> map) {
    return SharedExercisePayload(
      name: (map['en'] ?? map['name'] ?? 'Ejercicio').toString().trim(),
      muscleGroup: (map['mg'] ?? map['muscle_group'] ?? 'Cardio / Funcional')
          .toString()
          .trim(),
      equipment: (map['eq'] ?? map['equipment'] ?? 'Peso Corporal')
          .toString()
          .trim(),
      movementPattern: (map['mp'] ?? map['movement_pattern'] ?? 'squat')
          .toString()
          .trim(),
      targetSets: (map['s'] as num?)?.toInt() ?? 3,
      targetReps: (map['r'] ?? '10').toString(),
      notes: map['nt']?.toString(),
    );
  }
}

class SharedBlockPayload {
  final String name;
  final String blockType;
  final int? durationMinutes;
  final int? rounds;
  final int? workSeconds;
  final int? restSeconds;
  final String? notes;
  final List<SharedExercisePayload> exercises;

  const SharedBlockPayload({
    required this.name,
    required this.blockType,
    this.durationMinutes,
    this.rounds,
    this.workSeconds,
    this.restSeconds,
    this.notes,
    required this.exercises,
  });

  Map<String, dynamic> toCompactMap() => {
        'nm': name,
        'tp': blockType,
        if (durationMinutes != null) 'dm': durationMinutes,
        if (rounds != null) 'rd': rounds,
        if (workSeconds != null) 'ws': workSeconds,
        if (restSeconds != null) 'rs': restSeconds,
        if (notes != null && notes!.trim().isNotEmpty) 'nt': notes!.trim(),
        'ex': exercises.map((e) => e.toCompactMap()).toList(),
      };

  factory SharedBlockPayload.fromCompactMap(Map<String, dynamic> map) {
    final rawEx = (map['ex'] as List<dynamic>? ?? []);
    return SharedBlockPayload(
      name: (map['nm'] ?? 'Bloque').toString().trim(),
      blockType: (map['tp'] ?? 'strength').toString().trim(),
      durationMinutes: (map['dm'] as num?)?.toInt(),
      rounds: (map['rd'] as num?)?.toInt(),
      workSeconds: (map['ws'] as num?)?.toInt(),
      restSeconds: (map['rs'] as num?)?.toInt(),
      notes: map['nt']?.toString(),
      exercises: rawEx
          .whereType<Map>()
          .map((e) => SharedExercisePayload.fromCompactMap(
              Map<String, dynamic>.from(e)))
          .toList(),
    );
  }
}

class SharedDayPayload {
  final int dayNumber;
  final String dayName;
  final String dayNotes;
  final List<SharedBlockPayload> blocks;

  const SharedDayPayload({
    required this.dayNumber,
    required this.dayName,
    required this.dayNotes,
    required this.blocks,
  });

  Map<String, dynamic> toCompactMap() => {
        'dn': dayNumber,
        'nm': dayName,
        if (dayNotes.trim().isNotEmpty) 'nt': dayNotes.trim(),
        'bl': blocks.map((b) => b.toCompactMap()).toList(),
      };

  factory SharedDayPayload.fromCompactMap(Map<String, dynamic> map, int idx) {
    final rawBlocks = (map['bl'] as List<dynamic>? ?? []);
    return SharedDayPayload(
      dayNumber: (map['dn'] as num?)?.toInt() ?? (idx + 1),
      dayName: (map['nm'] ?? 'Día ${idx + 1}').toString().trim(),
      dayNotes: (map['nt'] ?? '').toString(),
      blocks: rawBlocks
          .whereType<Map>()
          .map((b) => SharedBlockPayload.fromCompactMap(
              Map<String, dynamic>.from(b)))
          .toList(),
    );
  }
}

class ParsedSharedRoutine {
  final String name;
  final String description;
  final List<SharedDayPayload> days;

  const ParsedSharedRoutine({
    required this.name,
    required this.description,
    required this.days,
  });

  int get totalBlocks =>
      days.fold(0, (acc, d) => acc + d.blocks.length);

  int get totalExercises => days.fold(
        0,
        (acc, d) =>
            acc + d.blocks.fold(0, (bAcc, b) => bAcc + b.exercises.length),
      );
}

class RoutineShareService {
  static const String tokenPrefix = 'IRONPULSE_RUTINA_V1:';

  /// Exporta una rutina completa como texto plano legible + código compacto importable
  /// en cualquier teléfono (WhatsApp, Telegram, SMS, Email, portapapeles).
  static Future<String> exportRoutineToShareText(Routine routine) async {
    final allExercises = await DatabaseService.instance.getAllExercises();
    final Map<int, Exercise> byId = {
      for (final e in allExercises)
        if (e.id != null) e.id!: e,
    };

    final List<SharedDayPayload> sharedDays = [];
    for (int dIdx = 0; dIdx < routine.days.length; dIdx++) {
      final day = routine.days[dIdx];
      final blocks = day.effectiveBlocks;
      final List<SharedBlockPayload> sharedBlocks = [];

      for (final blk in blocks) {
        final List<SharedExercisePayload> sharedExs = [];
        for (final item in blk.exercises) {
          final ex = item.exercise ?? byId[item.exerciseId];
          sharedExs.add(
            SharedExercisePayload(
              name: ex?.name ?? 'Ejercicio #${item.exerciseId}',
              muscleGroup: ex?.muscleGroup ?? 'Cardio / Funcional',
              equipment: ex?.equipment ?? 'Peso Corporal',
              movementPattern: ex?.movementPattern ?? 'squat',
              targetSets: item.targetSets,
              targetReps: item.targetReps,
              notes: item.notes,
            ),
          );
        }

        sharedBlocks.add(
          SharedBlockPayload(
            name: blk.name,
            blockType: blk.blockType,
            durationMinutes: blk.durationMinutes,
            rounds: blk.rounds,
            workSeconds: blk.workSeconds,
            restSeconds: blk.restSeconds,
            notes: blk.notes,
            exercises: sharedExs,
          ),
        );
      }

      sharedDays.add(
        SharedDayPayload(
          dayNumber: day.dayNumber,
          dayName: day.dayName,
          dayNotes: day.notes,
          blocks: sharedBlocks,
        ),
      );
    }

    final payload = {
      'v': 1,
      'n': routine.name,
      if (routine.description.trim().isNotEmpty)
        'desc': routine.description.trim(),
      'd': sharedDays.map((d) => d.toCompactMap()).toList(),
    };

    final jsonBytes = utf8.encode(jsonEncode(payload));
    final encodedToken = base64UrlEncode(jsonBytes).replaceAll('=', '');

    final totalBlocks = sharedDays.fold(0, (acc, d) => acc + d.blocks.length);
    final totalEx = sharedDays.fold(
      0,
      (acc, d) =>
          acc + d.blocks.fold(0, (bAcc, b) => bAcc + b.exercises.length),
    );

    final buf = StringBuffer();
    buf.writeln('🏋️ Rutina IronPulse: ${routine.name}');
    buf.writeln(
        '📅 ${sharedDays.length} días • $totalBlocks bloques • $totalEx ejercicios');
    for (final d in sharedDays) {
      final bCount = d.blocks.length;
      buf.writeln('• ${d.dayName} ($bCount ${bCount == 1 ? 'bloque' : 'bloques'})');
    }
    buf.writeln();
    buf.writeln(
        '📲 Para importarla en IronPulse Fitness: ve a Rutinas → "Importar" y pega este mensaje completo.');
    buf.writeln();
    buf.write('$tokenPrefix$encodedToken');
    return buf.toString();
  }

  /// Extrae y valida una rutina desde el mensaje completo pegado (WhatsApp/texto plano)
  /// o desde el código IRONPULSE_RUTINA_V1:... directamente.
  static ParsedSharedRoutine parseSharedRoutine(String rawInput) {
    final trimmed = rawInput.trim();
    if (trimmed.isEmpty) {
      throw const FormatException('Pega el texto o código de la rutina.');
    }

    Map<String, dynamic> data;
    final prefixIdx = trimmed.indexOf(tokenPrefix);
    if (prefixIdx != -1) {
      final afterPrefix =
          trimmed.substring(prefixIdx + tokenPrefix.length).trim();
      // Tomar caracteres base64url válidos incluso si WhatsApp/SMS insertó saltos de línea
      final tokenOnly = afterPrefix.replaceAll(RegExp(r'\s+'), '');
      final match = RegExp(r'^[A-Za-z0-9\-_]+').firstMatch(tokenOnly);
      if (match == null || match.group(0)!.isEmpty) {
        throw const FormatException(
            'El código de rutina está incompleto. Copia el mensaje completo.');
      }
      var b64 = match.group(0)!;
      final pad = (4 - (b64.length % 4)) % 4;
      b64 = b64 + ('=' * pad);
      try {
        final decodedBytes = base64Url.decode(b64);
        final decodedStr = utf8.decode(decodedBytes);
        final decoded = jsonDecode(decodedStr);
        if (decoded is! Map) {
          throw const FormatException('Formato de rutina inválido.');
        }
        data = Map<String, dynamic>.from(decoded);
      } catch (_) {
        throw const FormatException(
            'No se pudo leer el código de la rutina. Verifica haber copiado el mensaje completo sin cortar el final.');
      }
    } else if (trimmed.startsWith('{')) {
      try {
        final decoded = jsonDecode(trimmed);
        if (decoded is! Map) {
          throw const FormatException('JSON de rutina inválido.');
        }
        data = Map<String, dynamic>.from(decoded);
      } catch (_) {
        throw const FormatException(
            'El texto JSON pegado no tiene un formato válido.');
      }
    } else {
      throw const FormatException(
          'No se encontró el código "IRONPULSE_RUTINA_V1:..." en el texto pegado.');
    }

    final name = (data['n'] ?? data['name'] ?? '').toString().trim();
    final rawDays = (data['d'] ?? data['days']) as List<dynamic>?;
    if (name.isEmpty || rawDays == null || rawDays.isEmpty) {
      throw const FormatException(
          'La rutina compartida no contiene días ni ejercicios válidos.');
    }

    final days = <SharedDayPayload>[];
    for (int i = 0; i < rawDays.length; i++) {
      final d = rawDays[i];
      if (d is Map) {
        days.add(
            SharedDayPayload.fromCompactMap(Map<String, dynamic>.from(d), i));
      }
    }

    if (days.isEmpty) {
      throw const FormatException('La rutina compartida no contiene días válidos.');
    }

    return ParsedSharedRoutine(
      name: name,
      description: (data['desc'] ?? data['description'] ?? '').toString().trim(),
      days: days,
    );
  }

  /// Guarda la rutina importada en el perfil activo, emparejando ejercicios por nombre
  /// o creando automáticamente ejercicios personalizados si alguno no existe en el teléfono receptor.
  static Future<Routine> importSharedRoutine(
    ParsedSharedRoutine parsed, {
    bool setActive = true,
  }) async {
    final allExercises = await DatabaseService.instance.getAllExercises();
    final Map<String, Exercise> byLowerName = {
      for (final e in allExercises) e.name.trim().toLowerCase(): e,
    };

    final List<RoutineDay> routineDays = [];
    for (int dIdx = 0; dIdx < parsed.days.length; dIdx++) {
      final sd = parsed.days[dIdx];
      final List<RoutineBlock> blocks = [];

      for (int bIdx = 0; bIdx < sd.blocks.length; bIdx++) {
        final sb = sd.blocks[bIdx];
        final List<RoutineExerciseItem> items = [];

        for (int eIdx = 0; eIdx < sb.exercises.length; eIdx++) {
          final se = sb.exercises[eIdx];
          final key = se.name.trim().toLowerCase();
          Exercise? matched = byLowerName[key];

          // Coincidencia parcial suave si el nombre tiene pequeña variación
          matched ??= allExercises.cast<Exercise?>().firstWhere(
                (e) =>
                    e != null &&
                    (e.name.toLowerCase().contains(key) ||
                        key.contains(e.name.toLowerCase())),
                orElse: () => null,
              );

          if (matched == null) {
            final created = Exercise(
              name: se.name,
              muscleGroup: se.muscleGroup,
              secondaryMuscles: '',
              equipment: se.equipment,
              movementPattern: se.movementPattern,
              difficulty: 'Intermedio',
              instructions:
                  'Ejercicio personalizado importado desde una rutina compartida.',
              commonMistakes: '',
              isCustom: true,
            );
            matched =
                await DatabaseService.instance.insertCustomExercise(created);
            byLowerName[key] = matched;
            allExercises.add(matched);
          }

          items.add(
            RoutineExerciseItem(
              exerciseId: matched.id!,
              orderIndex: eIdx,
              targetSets: se.targetSets,
              targetReps: se.targetReps,
              notes: se.notes ?? '',
              exercise: matched,
            ),
          );
        }

        blocks.add(
          RoutineBlock(
            orderIndex: bIdx,
            name: sb.name,
            blockType: sb.blockType,
            durationMinutes: sb.durationMinutes,
            rounds: sb.rounds,
            workSeconds: sb.workSeconds,
            restSeconds: sb.restSeconds,
            notes: sb.notes ?? '',
            exercises: items,
          ),
        );
      }

      routineDays.add(
        RoutineDay(
          dayNumber: sd.dayNumber,
          dayName: sd.dayName,
          notes: sd.dayNotes,
          blocks: blocks,
        ),
      );
    }

    final routine = Routine(
      name: parsed.name,
      daysPerWeek: routineDays.length,
      description: parsed.description.isNotEmpty
          ? parsed.description
          : 'Rutina importada (${routineDays.length} días).',
      isActive: setActive,
      createdAt: DateTime.now().toIso8601String(),
      days: routineDays,
    );

    return DatabaseService.instance.saveRoutine(routine);
  }
}
