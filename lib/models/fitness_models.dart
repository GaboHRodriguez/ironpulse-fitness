class UserProfile {
  final int? id;
  final String username;
  final String weightUnit; // 'kg' or 'lb'
  final String gender; // 'male' ('Varón') or 'female' ('Mujer')
  final bool isActive;
  final String createdAt;

  UserProfile({
    this.id,
    required this.username,
    this.weightUnit = 'kg',
    this.gender = 'male',
    this.isActive = false,
    required this.createdAt,
  });

  bool get isFemale => gender.toLowerCase() == 'female';
  String get genderLabel => isFemale ? 'Mujer' : 'Varón';

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'username': username,
      'weight_unit': weightUnit,
      'gender': gender,
      'is_active': isActive ? 1 : 0,
      'created_at': createdAt,
    };
  }

  factory UserProfile.fromMap(Map<String, dynamic> map) {
    return UserProfile(
      id: map['id'] as int?,
      username: map['username'] as String,
      weightUnit: (map['weight_unit'] as String?) ?? 'kg',
      gender: (map['gender'] as String?) ?? 'male',
      isActive: (map['is_active'] as int? ?? 0) == 1,
      createdAt: (map['created_at'] as String?) ?? '',
    );
  }

  UserProfile copyWith({
    int? id,
    String? username,
    String? weightUnit,
    String? gender,
    bool? isActive,
    String? createdAt,
  }) {
    return UserProfile(
      id: id ?? this.id,
      username: username ?? this.username,
      weightUnit: weightUnit ?? this.weightUnit,
      gender: gender ?? this.gender,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class Exercise {
  final int? id;
  final String name;
  final String muscleGroup;
  final String secondaryMuscles;
  final String equipment;
  final String movementPattern;
  final String difficulty; // Principiante, Intermedio, Avanzado
  final String instructions;
  final String commonMistakes;
  final String? externalMediaUrl;
  final bool isCustom;

  Exercise({
    this.id,
    required this.name,
    required this.muscleGroup,
    required this.secondaryMuscles,
    required this.equipment,
    required this.movementPattern,
    this.difficulty = 'Intermedio',
    required this.instructions,
    required this.commonMistakes,
    this.externalMediaUrl,
    this.isCustom = false,
  });

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'name': name,
      'muscle_group': muscleGroup,
      'secondary_muscles': secondaryMuscles,
      'equipment': equipment,
      'movement_pattern': movementPattern,
      'difficulty': difficulty,
      'instructions': instructions,
      'common_mistakes': commonMistakes,
      'external_media_url': externalMediaUrl,
      'is_custom': isCustom ? 1 : 0,
    };
  }

  factory Exercise.fromMap(Map<String, dynamic> map) {
    return Exercise(
      id: map['id'] as int?,
      name: map['name'] as String,
      muscleGroup: map['muscle_group'] as String,
      secondaryMuscles: (map['secondary_muscles'] as String?) ?? '',
      equipment: map['equipment'] as String,
      movementPattern: (map['movement_pattern'] as String?) ?? 'bench_press',
      difficulty: (map['difficulty'] as String?) ?? 'Intermedio',
      instructions: (map['instructions'] as String?) ?? '',
      commonMistakes: (map['common_mistakes'] as String?) ?? '',
      externalMediaUrl: map['external_media_url'] as String?,
      isCustom: (map['is_custom'] as int? ?? 0) == 1,
    );
  }

  Exercise copyWith({
    int? id,
    String? name,
    String? muscleGroup,
    String? secondaryMuscles,
    String? equipment,
    String? movementPattern,
    String? difficulty,
    String? instructions,
    String? commonMistakes,
    String? externalMediaUrl,
    bool? isCustom,
  }) {
    return Exercise(
      id: id ?? this.id,
      name: name ?? this.name,
      muscleGroup: muscleGroup ?? this.muscleGroup,
      secondaryMuscles: secondaryMuscles ?? this.secondaryMuscles,
      equipment: equipment ?? this.equipment,
      movementPattern: movementPattern ?? this.movementPattern,
      difficulty: difficulty ?? this.difficulty,
      instructions: instructions ?? this.instructions,
      commonMistakes: commonMistakes ?? this.commonMistakes,
      externalMediaUrl: externalMediaUrl ?? this.externalMediaUrl,
      isCustom: isCustom ?? this.isCustom,
    );
  }
}

class Routine {
  final int? id;
  final int? userId;
  final String name;
  final int daysPerWeek;
  final String description;
  final bool isActive;
  final String createdAt;
  final List<RoutineDay> days;

  Routine({
    this.id,
    this.userId,
    required this.name,
    required this.daysPerWeek,
    required this.description,
    this.isActive = false,
    required this.createdAt,
    this.days = const [],
  });

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      'name': name,
      'days_per_week': daysPerWeek,
      'description': description,
      'is_active': isActive ? 1 : 0,
      'created_at': createdAt,
    };
  }

  factory Routine.fromMap(Map<String, dynamic> map, {List<RoutineDay> days = const []}) {
    return Routine(
      id: map['id'] as int?,
      userId: map['user_id'] as int?,
      name: map['name'] as String,
      daysPerWeek: map['days_per_week'] as int,
      description: (map['description'] as String?) ?? '',
      isActive: (map['is_active'] as int? ?? 0) == 1,
      createdAt: (map['created_at'] as String?) ?? '',
      days: days,
    );
  }

  Routine copyWith({
    int? id,
    int? userId,
    String? name,
    int? daysPerWeek,
    String? description,
    bool? isActive,
    String? createdAt,
    List<RoutineDay>? days,
  }) {
    return Routine(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      name: name ?? this.name,
      daysPerWeek: daysPerWeek ?? this.daysPerWeek,
      description: description ?? this.description,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      days: days ?? this.days,
    );
  }
}

/// Bloque dentro de un día de entrenamiento: puede ser un Bloque de Musculación
/// ('strength') o un Circuito metabólico/funcional ('emom', 'amrap', 'rounds', 'hiit').
class RoutineBlock {
  final int? id;
  final int? routineDayId;
  final int orderIndex;
  final String name; // Ej: "Bloque A (Fuerza)", "Bloque C (EMOM 20 min)"
  final String blockType; // 'strength', 'emom', 'amrap', 'rounds', 'hiit'
  final int? durationMinutes; // EMOM / AMRAP (ej. 20, 15, 40)
  final int? rounds; // Rondas / HIIT / Vueltas EMOM (ej. 6, 4, 20)
  final int? workSeconds; // HIIT trabajo (ej. 30)
  final int? restSeconds; // HIIT descanso (ej. 30)
  final String notes;
  final List<RoutineExerciseItem> exercises;

  RoutineBlock({
    this.id,
    this.routineDayId,
    this.orderIndex = 0,
    required this.name,
    this.blockType = 'strength',
    this.durationMinutes,
    this.rounds,
    this.workSeconds,
    this.restSeconds,
    this.notes = '',
    this.exercises = const [],
  });

  bool get isCircuit => blockType != 'strength';
  bool get isStrength => blockType == 'strength';

  String get typeBadgeLabel {
    switch (blockType) {
      case 'emom':
        final mins = durationMinutes ?? 20;
        final vueltas = rounds != null ? ' • $rounds vueltas' : '';
        return 'EMOM $mins MIN$vueltas';
      case 'amrap':
        return 'AMRAP ${durationMinutes ?? 15} MIN';
      case 'rounds':
        return 'CIRCUITO • ${rounds ?? 4} RONDAS';
      case 'hiit':
        return 'HIIT • ${rounds ?? 10} × ${workSeconds ?? 30}"/${restSeconds ?? 30}"';
      case 'strength':
      default:
        return 'BLOQUE MUSCULACIÓN';
    }
  }

  String get shortTypeLabel {
    switch (blockType) {
      case 'emom':
        return 'EMOM';
      case 'amrap':
        return 'AMRAP';
      case 'rounds':
        return 'Rondas';
      case 'hiit':
        return 'HIIT';
      case 'strength':
      default:
        return 'Musculación';
    }
  }

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      if (routineDayId != null) 'routine_day_id': routineDayId,
      'order_index': orderIndex,
      'name': name,
      'block_type': blockType,
      'duration_minutes': durationMinutes,
      'rounds': rounds,
      'work_seconds': workSeconds,
      'rest_seconds': restSeconds,
      'notes': notes,
    };
  }

  factory RoutineBlock.fromMap(
    Map<String, dynamic> map, {
    List<RoutineExerciseItem> exercises = const [],
  }) {
    return RoutineBlock(
      id: map['id'] as int?,
      routineDayId: map['routine_day_id'] as int?,
      orderIndex: (map['order_index'] as int?) ?? 0,
      name: (map['name'] as String?) ?? 'Bloque de Musculación',
      blockType: (map['block_type'] as String?) ?? 'strength',
      durationMinutes: map['duration_minutes'] as int?,
      rounds: map['rounds'] as int?,
      workSeconds: map['work_seconds'] as int?,
      restSeconds: map['rest_seconds'] as int?,
      notes: (map['notes'] as String?) ?? '',
      exercises: exercises,
    );
  }

  RoutineBlock copyWith({
    int? id,
    int? routineDayId,
    int? orderIndex,
    String? name,
    String? blockType,
    int? durationMinutes,
    int? rounds,
    int? workSeconds,
    int? restSeconds,
    String? notes,
    List<RoutineExerciseItem>? exercises,
  }) {
    return RoutineBlock(
      id: id ?? this.id,
      routineDayId: routineDayId ?? this.routineDayId,
      orderIndex: orderIndex ?? this.orderIndex,
      name: name ?? this.name,
      blockType: blockType ?? this.blockType,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      rounds: rounds ?? this.rounds,
      workSeconds: workSeconds ?? this.workSeconds,
      restSeconds: restSeconds ?? this.restSeconds,
      notes: notes ?? this.notes,
      exercises: exercises ?? this.exercises,
    );
  }
}

class RoutineDay {
  final int? id;
  final int? routineId;
  final int dayNumber; // 1..7
  final String dayName; // Ej: "Día 1: Tracción y Potencia Cardíaca"
  final String notes; // Ej: "Este día busca un ritmo constante (Zona 2-3)"
  final List<RoutineBlock> blocks;
  final List<RoutineExerciseItem> exercises; // Compatibilidad con rutinas legacy sin bloques

  RoutineDay({
    this.id,
    this.routineId,
    required this.dayNumber,
    required this.dayName,
    this.notes = '',
    this.blocks = const [],
    this.exercises = const [],
  });

  /// Devuelve los bloques efectivos del día (si una rutina vieja solo tiene ejercicios
  /// planos, los envuelve automáticamente en un Bloque de Musculación).
  List<RoutineBlock> get effectiveBlocks {
    if (blocks.isNotEmpty) return blocks;
    if (exercises.isNotEmpty) {
      return [
        RoutineBlock(
          routineDayId: id,
          orderIndex: 0,
          name: 'Bloque de Musculación',
          blockType: 'strength',
          exercises: exercises,
        ),
      ];
    }
    return const [];
  }

  /// Lista plana de todos los ejercicios del día (a través de todos los bloques y circuitos).
  List<RoutineExerciseItem> get allExercises {
    if (blocks.isNotEmpty) {
      return blocks.expand((b) => b.exercises).toList();
    }
    return exercises;
  }

  int get circuitsCount => effectiveBlocks.where((b) => b.isCircuit).length;
  int get strengthBlocksCount => effectiveBlocks.where((b) => b.isStrength).length;

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      if (routineId != null) 'routine_id': routineId,
      'day_number': dayNumber,
      'day_name': dayName,
      'day_notes': notes,
    };
  }

  factory RoutineDay.fromMap(
    Map<String, dynamic> map, {
    List<RoutineBlock> blocks = const [],
    List<RoutineExerciseItem> exercises = const [],
  }) {
    return RoutineDay(
      id: map['id'] as int?,
      routineId: map['routine_id'] as int?,
      dayNumber: map['day_number'] as int,
      dayName: map['day_name'] as String,
      notes: (map['day_notes'] as String?) ?? '',
      blocks: blocks,
      exercises: exercises,
    );
  }

  RoutineDay copyWith({
    int? id,
    int? routineId,
    int? dayNumber,
    String? dayName,
    String? notes,
    List<RoutineBlock>? blocks,
    List<RoutineExerciseItem>? exercises,
  }) {
    return RoutineDay(
      id: id ?? this.id,
      routineId: routineId ?? this.routineId,
      dayNumber: dayNumber ?? this.dayNumber,
      dayName: dayName ?? this.dayName,
      notes: notes ?? this.notes,
      blocks: blocks ?? this.blocks,
      exercises: exercises ?? this.exercises,
    );
  }
}

class RoutineExerciseItem {
  final int? id;
  final int? routineDayId;
  final int? blockId;
  final int exerciseId;
  final int orderIndex;
  final int targetSets;
  final String targetReps; // Ej: "8-12", "al fallo", "20 metros", "Minuto 1", "20 Calorías"
  final String notes;
  final Exercise? exercise;

  RoutineExerciseItem({
    this.id,
    this.routineDayId,
    this.blockId,
    required this.exerciseId,
    required this.orderIndex,
    required this.targetSets,
    required this.targetReps,
    this.notes = '',
    this.exercise,
  });

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      if (routineDayId != null) 'routine_day_id': routineDayId,
      if (blockId != null) 'block_id': blockId,
      'exercise_id': exerciseId,
      'order_index': orderIndex,
      'target_sets': targetSets,
      'target_reps': targetReps,
      'notes': notes,
    };
  }

  factory RoutineExerciseItem.fromMap(Map<String, dynamic> map, {Exercise? exercise}) {
    return RoutineExerciseItem(
      id: map['id'] as int?,
      routineDayId: map['routine_day_id'] as int?,
      blockId: map['block_id'] as int?,
      exerciseId: map['exercise_id'] as int,
      orderIndex: map['order_index'] as int? ?? 0,
      targetSets: map['target_sets'] as int? ?? 4,
      targetReps: (map['target_reps'] as String?) ?? '10',
      notes: (map['notes'] as String?) ?? '',
      exercise: exercise,
    );
  }

  RoutineExerciseItem copyWith({
    int? id,
    int? routineDayId,
    int? blockId,
    int? exerciseId,
    int? orderIndex,
    int? targetSets,
    String? targetReps,
    String? notes,
    Exercise? exercise,
  }) {
    return RoutineExerciseItem(
      id: id ?? this.id,
      routineDayId: routineDayId ?? this.routineDayId,
      blockId: blockId ?? this.blockId,
      exerciseId: exerciseId ?? this.exerciseId,
      orderIndex: orderIndex ?? this.orderIndex,
      targetSets: targetSets ?? this.targetSets,
      targetReps: targetReps ?? this.targetReps,
      notes: notes ?? this.notes,
      exercise: exercise ?? this.exercise,
    );
  }
}

class WorkoutCircuitLog {
  final int? id;
  final int? sessionId;
  final String blockName;
  final String blockType; // 'emom', 'amrap', 'rounds', 'hiit'
  final String targetSummary;
  final String resultValue; // Ej: "Completado (20/20 min)", "6 rondas • 14:32", "5 rondas + 12 reps"
  final int durationSeconds;
  final String notes;
  final String loggedAt;

  WorkoutCircuitLog({
    this.id,
    this.sessionId,
    required this.blockName,
    required this.blockType,
    this.targetSummary = '',
    required this.resultValue,
    this.durationSeconds = 0,
    this.notes = '',
    required this.loggedAt,
  });

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      if (sessionId != null) 'session_id': sessionId,
      'block_name': blockName,
      'block_type': blockType,
      'target_summary': targetSummary,
      'result_value': resultValue,
      'duration_seconds': durationSeconds,
      'notes': notes,
      'logged_at': loggedAt,
    };
  }

  factory WorkoutCircuitLog.fromMap(Map<String, dynamic> map) {
    return WorkoutCircuitLog(
      id: map['id'] as int?,
      sessionId: map['session_id'] as int?,
      blockName: (map['block_name'] as String?) ?? 'Circuito',
      blockType: (map['block_type'] as String?) ?? 'rounds',
      targetSummary: (map['target_summary'] as String?) ?? '',
      resultValue: (map['result_value'] as String?) ?? 'Completado',
      durationSeconds: (map['duration_seconds'] as int?) ?? 0,
      notes: (map['notes'] as String?) ?? '',
      loggedAt: (map['logged_at'] as String?) ?? '',
    );
  }
}

class WorkoutSession {
  final int? id;
  final int? userId;
  final int? routineId;
  final int? routineDayId;
  final String routineName;
  final String dayName;
  final String sessionDate; // ISO 8601
  final int durationSeconds;
  final String notes;
  final List<WorkoutSetLog> setLogs;
  final List<WorkoutCircuitLog> circuitLogs;

  WorkoutSession({
    this.id,
    this.userId,
    this.routineId,
    this.routineDayId,
    required this.routineName,
    required this.dayName,
    required this.sessionDate,
    this.durationSeconds = 0,
    this.notes = '',
    this.setLogs = const [],
    this.circuitLogs = const [],
  });

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      'routine_id': routineId,
      'routine_day_id': routineDayId,
      'routine_name': routineName,
      'day_name': dayName,
      'session_date': sessionDate,
      'duration_seconds': durationSeconds,
      'notes': notes,
    };
  }

  factory WorkoutSession.fromMap(
    Map<String, dynamic> map, {
    List<WorkoutSetLog> setLogs = const [],
    List<WorkoutCircuitLog> circuitLogs = const [],
  }) {
    return WorkoutSession(
      id: map['id'] as int?,
      userId: map['user_id'] as int?,
      routineId: map['routine_id'] as int?,
      routineDayId: map['routine_day_id'] as int?,
      routineName: (map['routine_name'] as String?) ?? 'Entrenamiento',
      dayName: (map['day_name'] as String?) ?? 'Sesión libre',
      sessionDate: map['session_date'] as String,
      durationSeconds: (map['duration_seconds'] as int?) ?? 0,
      notes: (map['notes'] as String?) ?? '',
      setLogs: setLogs,
      circuitLogs: circuitLogs,
    );
  }
}

class WorkoutSetLog {
  final int? id;
  final int? sessionId;
  final int exerciseId;
  final String? exerciseName;
  final String? equipment;
  final int setNumber; // 1, 2, 3, 4...
  final double weight;
  final int reps;
  final bool isCompleted;
  final String loggedAt;

  WorkoutSetLog({
    this.id,
    this.sessionId,
    required this.exerciseId,
    this.exerciseName,
    this.equipment,
    required this.setNumber,
    required this.weight,
    required this.reps,
    this.isCompleted = true,
    required this.loggedAt,
  });

  /// Fórmula de Epley para estimar 1RM (Repetición Máxima)
  double get estimatedOneRepMax {
    if (weight <= 0 || reps <= 0) return 0;
    if (reps == 1) return weight;
    return weight * (1 + reps / 30.0);
  }

  /// Volumen de la serie (Peso * Repeticiones)
  double get volume => weight * reps;

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      if (sessionId != null) 'session_id': sessionId,
      'exercise_id': exerciseId,
      'set_number': setNumber,
      'weight': weight,
      'reps': reps,
      'is_completed': isCompleted ? 1 : 0,
      'logged_at': loggedAt,
    };
  }

  factory WorkoutSetLog.fromMap(Map<String, dynamic> map) {
    return WorkoutSetLog(
      id: map['id'] as int?,
      sessionId: map['session_id'] as int?,
      exerciseId: map['exercise_id'] as int,
      exerciseName: map['exercise_name'] as String?,
      equipment: map['equipment'] as String?,
      setNumber: map['set_number'] as int,
      weight: (map['weight'] as num).toDouble(),
      reps: map['reps'] as int,
      isCompleted: (map['is_completed'] as int? ?? 1) == 1,
      loggedAt: (map['logged_at'] as String?) ?? '',
    );
  }
}
