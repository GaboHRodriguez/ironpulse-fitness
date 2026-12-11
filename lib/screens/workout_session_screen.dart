import 'dart:async';
import 'package:flutter/material.dart';
import '../models/fitness_models.dart';
import '../services/database_service.dart';
import '../widgets/exercise_technique_animation.dart';
import 'circuit_player_screen.dart';
import 'routines_screen.dart' show blockTypeColor, blockTypeIcon;

class WorkoutSessionScreen extends StatefulWidget {
  final String username;
  final String weightUnit;
  final Routine routine;
  final RoutineDay routineDay;

  const WorkoutSessionScreen({
    super.key,
    required this.username,
    required this.weightUnit,
    required this.routine,
    required this.routineDay,
  });

  @override
  State<WorkoutSessionScreen> createState() => _WorkoutSessionScreenState();
}

class _WorkoutSessionScreenState extends State<WorkoutSessionScreen> {
  final List<_BlockSessionTracker> _blockTrackers = [];
  bool _loading = true;
  late Timer _timer;
  int _elapsedSeconds = 0;

  @override
  void initState() {
    super.initState();
    _initSessionData();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      setState(() {
        _elapsedSeconds++;
        for (final blk in _blockTrackers) {
          if (blk.block.isCircuit && blk.circuitTimerRunning) {
            _tickCircuit(blk);
          }
        }
      });
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    for (final blk in _blockTrackers) {
      blk.resultNotesCtrl.dispose();
      for (final tr in blk.exerciseTrackers) {
        for (final s in tr.sets) {
          s.weightCtrl.dispose();
          s.repsCtrl.dispose();
        }
      }
      for (final ce in blk.circuitExercises) {
        ce.weightCtrl.dispose();
      }
    }
    super.dispose();
  }

  void _tickCircuit(_BlockSessionTracker blk) {
    final type = blk.block.blockType;
    blk.circuitElapsedSeconds++;

    if (type == 'emom') {
      final totalSecs = (blk.block.durationMinutes ?? 20) * 60;
      if (blk.circuitElapsedSeconds >= totalSecs) {
        blk.circuitTimerRunning = false;
        blk.circuitCompleted = true;
      }
    } else if (type == 'amrap') {
      final totalSecs = (blk.block.durationMinutes ?? 15) * 60;
      if (blk.circuitElapsedSeconds >= totalSecs) {
        blk.circuitTimerRunning = false;
        blk.circuitCompleted = true;
      }
    } else if (type == 'hiit') {
      final work = blk.block.workSeconds ?? 30;
      final rest = blk.block.restSeconds ?? 30;
      final totalRounds = blk.block.rounds ?? 10;
      final cycle = work + rest;
      final totalSecs = cycle * totalRounds;
      if (blk.circuitElapsedSeconds >= totalSecs) {
        blk.circuitTimerRunning = false;
        blk.circuitCompleted = true;
        blk.completedRounds = totalRounds;
      } else if (cycle > 0) {
        blk.completedRounds = (blk.circuitElapsedSeconds ~/ cycle);
      }
    }
  }

  String _formatDuration(int totalSeconds) {
    final clamped = totalSeconds < 0 ? 0 : totalSeconds;
    final m = (clamped ~/ 60).toString().padLeft(2, '0');
    final s = (clamped % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  int _parseDefaultReps(String targetReps) {
    final match = RegExp(r'\d+').firstMatch(targetReps);
    if (match != null) {
      return int.tryParse(match.group(0)!) ?? 10;
    }
    return 10;
  }

  Future<void> _initSessionData() async {
    setState(() => _loading = true);
    final List<_BlockSessionTracker> blocksList = [];
    final effectiveBlocks = widget.routineDay.effectiveBlocks;

    for (final blk in effectiveBlocks) {
      if (blk.isStrength) {
        final List<_ExerciseSessionTracker> exTrackers = [];
        for (final item in blk.exercises) {
          final ex = item.exercise ??
              await DatabaseService.instance.getExerciseById(item.exerciseId);
          if (ex == null) continue;

          final lastSetsMap = await DatabaseService.instance
              .getLastSessionSetsForExercise(item.exerciseId);
          final prLog = await DatabaseService.instance
              .getPersonalRecordForExercise(item.exerciseId);

          final defaultReps = _parseDefaultReps(item.targetReps);
          final List<_SetEntryController> setEntries = [];

          for (int sNum = 1; sNum <= item.targetSets; sNum++) {
            final prevLog = lastSetsMap[sNum] ?? lastSetsMap[1];
            final initialWeight = prevLog != null
                ? (prevLog.weight % 1 == 0
                    ? prevLog.weight.toInt().toString()
                    : prevLog.weight.toString())
                : '';
            final initialReps = prevLog != null
                ? prevLog.reps.toString()
                : defaultReps.toString();

            setEntries.add(
              _SetEntryController(
                setNumber: sNum,
                previousLog: prevLog,
                weightCtrl: TextEditingController(text: initialWeight),
                repsCtrl: TextEditingController(text: initialReps),
                isCompleted: false,
              ),
            );
          }

          exTrackers.add(
            _ExerciseSessionTracker(
              routineItem: item,
              exercise: ex,
              lastSessionSets: lastSetsMap,
              personalRecord: prLog,
              sets: setEntries,
            ),
          );
        }

        blocksList.add(
          _BlockSessionTracker(
            block: blk,
            exerciseTrackers: exTrackers,
            circuitExercises: [],
          ),
        );
      } else {
        // Circuito (EMOM / AMRAP / Rondas / HIIT)
        final List<_CircuitExerciseTracker> cExercises = [];
        for (final item in blk.exercises) {
          final ex = item.exercise ??
              await DatabaseService.instance.getExerciseById(item.exerciseId);
          if (ex == null) continue;
          final lastSetsMap = await DatabaseService.instance
              .getLastSessionSetsForExercise(item.exerciseId);
          final prevLog = lastSetsMap[1];
          final initialWeight = prevLog != null && prevLog.weight > 0
              ? (prevLog.weight % 1 == 0
                  ? prevLog.weight.toInt().toString()
                  : prevLog.weight.toString())
              : '';

          cExercises.add(
            _CircuitExerciseTracker(
              routineItem: item,
              exercise: ex,
              previousWeight: prevLog?.weight,
              weightCtrl: TextEditingController(text: initialWeight),
            ),
          );
        }

        blocksList.add(
          _BlockSessionTracker(
            block: blk,
            exerciseTrackers: [],
            circuitExercises: cExercises,
          ),
        );
      }
    }

    if (mounted) {
      setState(() {
        _blockTrackers
          ..clear()
          ..addAll(blocksList);
        _loading = false;
      });
    }
  }

  void _addExtraSet(_ExerciseSessionTracker tracker) {
    setState(() {
      final nextSetNumber = tracker.sets.length + 1;
      final lastSet = tracker.sets.isNotEmpty ? tracker.sets.last : null;
      final prevLog =
          tracker.lastSessionSets[nextSetNumber] ?? lastSet?.previousLog;

      tracker.sets.add(
        _SetEntryController(
          setNumber: nextSetNumber,
          previousLog: prevLog,
          weightCtrl: TextEditingController(
            text: lastSet?.weightCtrl.text ?? '',
          ),
          repsCtrl: TextEditingController(
            text: lastSet?.repsCtrl.text ?? '10',
          ),
          isCompleted: false,
        ),
      );
    });
  }

  void _removeLastSet(_ExerciseSessionTracker tracker) {
    if (tracker.sets.length <= 1) return;
    setState(() {
      final removed = tracker.sets.removeLast();
      removed.weightCtrl.dispose();
      removed.repsCtrl.dispose();
    });
  }

  void _adjustWeight(TextEditingController ctrl, double delta) {
    final current = double.tryParse(ctrl.text.replaceAll(',', '.')) ?? 0.0;
    final next = (current + delta).clamp(0.0, 1500.0);
    ctrl.text =
        next % 1 == 0 ? next.toInt().toString() : next.toStringAsFixed(1);
    setState(() {});
  }

  String _buildCircuitResultString(_BlockSessionTracker blk) {
    final type = blk.block.blockType;
    final timeStr = _formatDuration(blk.circuitElapsedSeconds);
    switch (type) {
      case 'emom':
        final mins = blk.block.durationMinutes ?? 20;
        final doneMins = (blk.circuitElapsedSeconds ~/ 60).clamp(0, mins);
        return blk.circuitCompleted
            ? 'Completado ($mins/$mins min)'
            : 'Registrado ($doneMins/$mins min • $timeStr)';
      case 'amrap':
        final mins = blk.block.durationMinutes ?? 15;
        return '${blk.completedRounds} rondas en $mins min ($timeStr)';
      case 'rounds':
        final target = blk.block.rounds ?? 4;
        return '${blk.completedRounds}/$target rondas • Tiempo: $timeStr';
      case 'hiit':
        final target = blk.block.rounds ?? 10;
        return '${blk.completedRounds}/$target intervalos • $timeStr';
      default:
        return blk.circuitCompleted ? 'Completado ($timeStr)' : timeStr;
    }
  }

  Future<void> _finishAndSaveWorkout() async {
    final List<WorkoutSetLog> logsToSave = [];
    final List<WorkoutCircuitLog> circuitsToSave = [];
    final nowIso = DateTime.now().toIso8601String();

    for (final blk in _blockTrackers) {
      if (blk.block.isStrength) {
        for (final tr in blk.exerciseTrackers) {
          for (final s in tr.sets) {
            final w =
                double.tryParse(s.weightCtrl.text.replaceAll(',', '.')) ?? 0.0;
            final r = int.tryParse(s.repsCtrl.text.trim()) ?? 0;
            if (s.isCompleted || w > 0) {
              logsToSave.add(
                WorkoutSetLog(
                  exerciseId: tr.exercise.id!,
                  setNumber: s.setNumber,
                  weight: w,
                  reps: r > 0 ? r : 1,
                  isCompleted: true,
                  loggedAt: nowIso,
                ),
              );
            }
          }
        }
      } else {
        // Guardar pesos usados en ejercicios del circuito (para recordarlos la próxima vez)
        bool hasCircuitActivity = blk.circuitCompleted ||
            blk.completedRounds > 0 ||
            blk.circuitElapsedSeconds > 0 ||
            blk.resultNotesCtrl.text.trim().isNotEmpty;

        for (final ce in blk.circuitExercises) {
          final w =
              double.tryParse(ce.weightCtrl.text.replaceAll(',', '.')) ?? 0.0;
          if (w > 0) {
            hasCircuitActivity = true;
            logsToSave.add(
              WorkoutSetLog(
                exerciseId: ce.exercise.id!,
                setNumber: 1,
                weight: w,
                reps: _parseDefaultReps(ce.routineItem.targetReps),
                isCompleted: true,
                loggedAt: nowIso,
              ),
            );
          }
        }

        if (hasCircuitActivity) {
          circuitsToSave.add(
            WorkoutCircuitLog(
              blockName: blk.block.name,
              blockType: blk.block.blockType,
              targetSummary: blk.block.typeBadgeLabel,
              resultValue: _buildCircuitResultString(blk),
              durationSeconds: blk.circuitElapsedSeconds,
              notes: blk.resultNotesCtrl.text.trim(),
              loggedAt: nowIso,
            ),
          );
        }
      }
    }

    if (logsToSave.isEmpty && circuitsToSave.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '${widget.username}, registra al menos una serie, un peso o completa un circuito antes de guardar.',
          ),
        ),
      );
      return;
    }

    final session = WorkoutSession(
      routineId: widget.routine.id,
      routineDayId: widget.routineDay.id,
      routineName: widget.routine.name,
      dayName: widget.routineDay.dayName,
      sessionDate: nowIso,
      durationSeconds: _elapsedSeconds,
      setLogs: logsToSave,
      circuitLogs: circuitsToSave,
    );

    await DatabaseService.instance.saveWorkoutSession(session);

    if (mounted) {
      await showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          backgroundColor: const Color(0xFF161D2B),
          title: Row(
            children: [
              const Icon(Icons.emoji_events_rounded,
                  color: Color(0xFFCCFF00), size: 28),
              const SizedBox(width: 10),
              Expanded(
                child: Text('¡Gran entrenamiento, ${widget.username}!'),
              ),
            ],
          ),
          content: Text(
            'Resumen guardado en tu historial:\n'
            '• ${logsToSave.length} series / registros de carga\n'
            '• ${circuitsToSave.length} circuitos metabólicos completados\n\n'
            'En tu próxima sesión de "${widget.routineDay.dayName}", el asistente recordará tus pesos automáticamente.',
          ),
          actions: [
            FilledButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Continuar'),
            ),
          ],
        ),
      );
      if (mounted) {
        Navigator.pop(context, true);
      }
    }
  }

  Widget _buildStrengthExerciseCard(
      _ExerciseSessionTracker tr, int displayIndex) {
    final firstPrev = tr.lastSessionSets[1];

    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  backgroundColor: const Color(0xFF00E5FF).withOpacity(0.18),
                  foregroundColor: const Color(0xFF00E5FF),
                  child: Text(
                    '$displayIndex',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        tr.exercise.name,
                        style: const TextStyle(
                          fontSize: 16.5,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Modalidad: ${tr.exercise.equipment} • Meta: ${tr.routineItem.targetSets} series × ${tr.routineItem.targetReps} reps',
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 12.5,
                        ),
                      ),
                      if (tr.routineItem.notes.isNotEmpty) ...[
                        const SizedBox(height: 3),
                        Text(
                          'Nota: ${tr.routineItem.notes}',
                          style: const TextStyle(
                            color: Color(0xFF00E5FF),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                OutlinedButton.icon(
                  onPressed: () {
                    setState(() {
                      tr.showAnimation = !tr.showAnimation;
                    });
                  },
                  icon: Icon(
                    tr.showAnimation
                        ? Icons.visibility_off_outlined
                        : Icons.play_circle_outline,
                    size: 17,
                  ),
                  label: Text(
                    tr.showAnimation ? 'Ocultar' : 'Técnica',
                    style: const TextStyle(fontSize: 12),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
              decoration: BoxDecoration(
                color: firstPrev != null
                    ? const Color(0xFFCCFF00).withOpacity(0.12)
                    : Colors.white.withOpacity(0.05),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: firstPrev != null
                      ? const Color(0xFFCCFF00).withOpacity(0.45)
                      : Colors.white12,
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    firstPrev != null
                        ? Icons.history_edu_rounded
                        : Icons.info_outline_rounded,
                    color: firstPrev != null
                        ? const Color(0xFFCCFF00)
                        : Colors.white60,
                    size: 20,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      firstPrev != null
                          ? 'Última vez comenzaste la Serie 1 con ${firstPrev.weight} ${widget.weightUnit} (${firstPrev.reps} reps). '
                              '${tr.personalRecord != null ? "• Récord: ${tr.personalRecord!.weight} ${widget.weightUnit}" : ""}'
                          : 'Primera vez registrando este ejercicio. Anota el peso de cada serie para recordarlo en tu próxima sesión.',
                      style: TextStyle(
                        color: firstPrev != null
                            ? const Color(0xFFCCFF00)
                            : Colors.white70,
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            if (tr.showAnimation) ...[
              const SizedBox(height: 12),
              ExerciseTechniqueAnimation(
                exercise: tr.exercise,
                height: 255,
              ),
              const SizedBox(height: 8),
              Text(
                tr.exercise.instructions,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 12.5,
                  height: 1.4,
                ),
              ),
            ],

            const SizedBox(height: 14),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6),
              child: Row(
                children: [
                  const SizedBox(
                    width: 48,
                    child: Text(
                      'SERIE',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: Colors.white54,
                      ),
                    ),
                  ),
                  const Expanded(
                    flex: 3,
                    child: Text(
                      'ANTERIOR',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: Colors.white54,
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 4,
                    child: Text(
                      'PESO (${widget.weightUnit.toUpperCase()})',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: Colors.white54,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Expanded(
                    flex: 2,
                    child: Text(
                      'REPS',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: Colors.white54,
                      ),
                    ),
                  ),
                  const SizedBox(
                    width: 44,
                    child: Center(
                      child: Text(
                        'OK',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: Colors.white54,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 6),

            ...tr.sets.map((s) {
              final prevText = s.previousLog != null
                  ? '${s.previousLog!.weight} ${widget.weightUnit} × ${s.previousLog!.reps}'
                  : 'Sin registro';

              return Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                decoration: BoxDecoration(
                  color: s.isCompleted
                      ? const Color(0xFFCCFF00).withOpacity(0.12)
                      : const Color(0xFF101520),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: s.isCompleted
                        ? const Color(0xFFCCFF00)
                        : const Color(0xFF232F46),
                  ),
                ),
                child: Row(
                  children: [
                    SizedBox(
                      width: 44,
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.white10,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          '#${s.setNumber}',
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      flex: 3,
                      child: Text(
                        prevText,
                        style: TextStyle(
                          color: s.previousLog != null
                              ? const Color(0xFF00E5FF)
                              : Colors.white38,
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 4,
                      child: Row(
                        children: [
                          InkWell(
                            onTap: () => _adjustWeight(s.weightCtrl, -2.5),
                            child: Container(
                              padding: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                color: Colors.white10,
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: const Icon(Icons.remove, size: 15),
                            ),
                          ),
                          const SizedBox(width: 4),
                          Expanded(
                            child: TextField(
                              controller: s.weightCtrl,
                              keyboardType:
                                  const TextInputType.numberWithOptions(
                                      decimal: true),
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                              decoration: const InputDecoration(
                                isDense: true,
                                contentPadding: EdgeInsets.symmetric(
                                  horizontal: 6,
                                  vertical: 8,
                                ),
                                hintText: '0',
                              ),
                            ),
                          ),
                          const SizedBox(width: 4),
                          InkWell(
                            onTap: () => _adjustWeight(s.weightCtrl, 2.5),
                            child: Container(
                              padding: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                color: Colors.white10,
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: const Icon(Icons.add, size: 15),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      flex: 2,
                      child: TextField(
                        controller: s.repsCtrl,
                        keyboardType: TextInputType.number,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                        decoration: const InputDecoration(
                          isDense: true,
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 8,
                          ),
                          hintText: '10',
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 44,
                      child: IconButton(
                        icon: Icon(
                          s.isCompleted
                              ? Icons.check_circle_rounded
                              : Icons.radio_button_unchecked_rounded,
                          color: s.isCompleted
                              ? const Color(0xFFCCFF00)
                              : Colors.white54,
                        ),
                        onPressed: () {
                          setState(() {
                            s.isCompleted = !s.isCompleted;
                          });
                        },
                      ),
                    ),
                  ],
                ),
              );
            }),

            Row(
              children: [
                TextButton.icon(
                  onPressed: () => _addExtraSet(tr),
                  icon: const Icon(Icons.add, size: 17),
                  label: const Text('Añadir Serie'),
                ),
                if (tr.sets.length > 1)
                  TextButton.icon(
                    onPressed: () => _removeLastSet(tr),
                    icon: const Icon(Icons.remove,
                        size: 17, color: Colors.white54),
                    label: const Text(
                      'Quitar última',
                      style: TextStyle(color: Colors.white54),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _openCircuitPlayer(_BlockSessionTracker blk) async {
    // Pausar cualquier reloj en segundo plano del bloque mientras está en pantalla completa
    setState(() => blk.circuitTimerRunning = false);

    final bool isStrength = !blk.block.isCircuit;
    final exercises = isStrength
        ? blk.exerciseTrackers.map((e) => e.exercise).toList()
        : blk.circuitExercises.map((e) => e.exercise).toList();
    final routineItems = isStrength
        ? blk.exerciseTrackers.map((e) => e.routineItem).toList()
        : blk.circuitExercises.map((e) => e.routineItem).toList();
    final enteredWeights = isStrength
        ? blk.exerciseTrackers
            .map((e) => e.sets.isNotEmpty ? e.sets.first.weightCtrl.text : '')
            .toList()
        : blk.circuitExercises.map((e) => e.weightCtrl.text).toList();

    final result = await Navigator.push<CircuitRunResult>(
      context,
      MaterialPageRoute(
        builder: (_) => CircuitPlayerScreen(
          block: blk.block,
          exercises: exercises,
          routineItems: routineItems,
          enteredWeights: enteredWeights,
          weightUnit: widget.weightUnit,
          initialElapsedSeconds: blk.circuitElapsedSeconds,
          initialCompletedRounds: blk.completedRounds,
        ),
      ),
    );

    if (result != null && mounted) {
      setState(() {
        blk.circuitElapsedSeconds = result.elapsedSeconds;
        blk.completedRounds = result.completedRounds;
        if (result.isCompleted) {
          blk.circuitCompleted = true;
        }
      });
    }
  }

  Widget _buildCircuitBlockCard(_BlockSessionTracker blk) {
    final b = blk.block;
    final color = blockTypeColor(b.blockType);
    final elapsed = blk.circuitElapsedSeconds;

    // Calcular display principal del temporizador según el tipo de circuito
    String timerMainDisplay = _formatDuration(elapsed);
    String phaseHeadline = b.typeBadgeLabel;
    Color phaseColor = color;
    int activeStationIdx = -1;

    if (b.blockType == 'emom') {
      final totalMins = b.durationMinutes ?? 20;
      final totalSecs = totalMins * 60;
      final remainingTotal = (totalSecs - elapsed).clamp(0, totalSecs);
      final currentMinNumber =
          ((elapsed ~/ 60) + 1).clamp(1, totalMins);
      final secsLeftInMin = 60 - (elapsed % 60);
      timerMainDisplay = _formatDuration(remainingTotal);
      phaseHeadline =
          'MINUTO $currentMinNumber / $totalMins  •  Cambio en ${secsLeftInMin}s';
      if (blk.circuitExercises.isNotEmpty &&
          (blk.circuitTimerRunning || elapsed > 0)) {
        activeStationIdx = (elapsed ~/ 60) % blk.circuitExercises.length;
      }
    } else if (b.blockType == 'amrap') {
      final totalSecs = (b.durationMinutes ?? 15) * 60;
      final remaining = (totalSecs - elapsed).clamp(0, totalSecs);
      timerMainDisplay = _formatDuration(remaining);
      phaseHeadline =
          'CUENTA REGRESIVA  •  ${blk.completedRounds} RONDAS COMPLETADAS';
    } else if (b.blockType == 'rounds') {
      final targetRounds = b.rounds ?? 4;
      timerMainDisplay = _formatDuration(elapsed);
      phaseHeadline = 'RONDAS: ${blk.completedRounds} / $targetRounds';
    } else if (b.blockType == 'hiit') {
      final work = b.workSeconds ?? 30;
      final rest = b.restSeconds ?? 30;
      final totalRounds = b.rounds ?? 10;
      final cycle = (work + rest).clamp(1, 3600);
      final posInCycle = elapsed % cycle;
      final isWork = posInCycle < work;
      final currentRound = ((elapsed ~/ cycle) + 1).clamp(1, totalRounds);
      final secsLeft = isWork ? (work - posInCycle) : (cycle - posInCycle);
      timerMainDisplay = _formatDuration(secsLeft);
      phaseHeadline = isWork
          ? 'TRABAJO INTENSO  •  RONDA $currentRound / $totalRounds'
          : 'DESCANSO PASIVO  •  RONDA $currentRound / $totalRounds';
      phaseColor =
          isWork ? const Color(0xFFCCFF00) : const Color(0xFF00E5FF);
    }

    return Card(
      margin: const EdgeInsets.only(bottom: 18),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(
          color: blk.circuitCompleted
              ? const Color(0xFFCCFF00)
              : color.withOpacity(0.65),
          width: blk.circuitCompleted ? 2.0 : 1.4,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Encabezado del Circuito
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: color.withOpacity(0.18),
                  foregroundColor: color,
                  child: Icon(blockTypeIcon(b.blockType)),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        b.name,
                        style: TextStyle(
                          color: color,
                          fontSize: 17,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      Text(
                        b.typeBadgeLabel,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                FilterChip(
                  selected: blk.circuitCompleted,
                  selectedColor: const Color(0xFFCCFF00).withOpacity(0.25),
                  label: Text(
                    blk.circuitCompleted ? 'Completado' : 'Marcar OK',
                    style: TextStyle(
                      color: blk.circuitCompleted
                          ? const Color(0xFFCCFF00)
                          : Colors.white70,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                  onSelected: (v) {
                    setState(() => blk.circuitCompleted = v);
                  },
                ),
              ],
            ),
            if (b.notes.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(
                b.notes,
                style: const TextStyle(color: Colors.white60, fontSize: 12.5),
              ),
            ],
            const SizedBox(height: 14),

            // Panel de Temporizador Integrado del Circuito
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFF0E1420),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: phaseColor.withOpacity(0.5)),
              ),
              child: Column(
                children: [
                  Text(
                    phaseHeadline,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: phaseColor,
                      fontWeight: FontWeight.w900,
                      fontSize: 12,
                      letterSpacing: 0.6,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    timerMainDisplay,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 38,
                      fontWeight: FontWeight.w900,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 10,
                    runSpacing: 8,
                    alignment: WrapAlignment.center,
                    children: [
                      FilledButton.icon(
                        style: FilledButton.styleFrom(
                          backgroundColor: color,
                          foregroundColor: Colors.black,
                        ),
                        onPressed: () => _openCircuitPlayer(blk),
                        icon: const Icon(Icons.play_arrow_rounded),
                        label: Text(
                          elapsed > 0
                              ? 'Reanudar Circuito (Pantalla Completa)'
                              : 'Iniciar Circuito (Temporizador + Audio)',
                        ),
                      ),
                      OutlinedButton.icon(
                        onPressed: () {
                          setState(() {
                            blk.circuitTimerRunning = false;
                            blk.circuitElapsedSeconds = 0;
                            blk.completedRounds = 0;
                            blk.circuitCompleted = false;
                          });
                        },
                        icon: const Icon(Icons.replay_rounded, size: 18),
                        label: const Text('Reiniciar'),
                      ),
                      if (b.blockType == 'amrap' || b.blockType == 'rounds') ...[
                        FilledButton.tonalIcon(
                          onPressed: () {
                            setState(() {
                              blk.completedRounds++;
                              if (b.blockType == 'rounds' &&
                                  b.rounds != null &&
                                  blk.completedRounds >= b.rounds!) {
                                blk.circuitCompleted = true;
                                blk.circuitTimerRunning = false;
                              }
                            });
                          },
                          icon: const Icon(Icons.add_circle_outline, size: 18),
                          label: Text('+1 Ronda (${blk.completedRounds})'),
                        ),
                        if (blk.completedRounds > 0)
                          IconButton(
                            tooltip: 'Restar 1 ronda',
                            icon: const Icon(Icons.remove_circle_outline,
                                color: Colors.white54),
                            onPressed: () {
                              setState(() {
                                if (blk.completedRounds > 0) {
                                  blk.completedRounds--;
                                }
                              });
                            },
                          ),
                      ],
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 14),
            const Text(
              'Estaciones / Ejercicios del Circuito:',
              style: TextStyle(
                color: Colors.white70,
                fontWeight: FontWeight.bold,
                fontSize: 13,
              ),
            ),
            const SizedBox(height: 8),

            // Estaciones del Circuito con Técnica 3D + Peso Opcional
            ...List.generate(blk.circuitExercises.length, (idx) {
              final ce = blk.circuitExercises[idx];
              final isCurrentStation = idx == activeStationIdx;
              return Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(11),
                decoration: BoxDecoration(
                  color: isCurrentStation
                      ? color.withOpacity(0.15)
                      : const Color(0xFF101622),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isCurrentStation ? color : const Color(0xFF232F46),
                    width: isCurrentStation ? 1.8 : 1.0,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 9, vertical: 4),
                          decoration: BoxDecoration(
                            color: color.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            ce.routineItem.targetReps,
                            style: TextStyle(
                              color: color,
                              fontWeight: FontWeight.w900,
                              fontSize: 12,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                ce.exercise.name,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                              Text(
                                '${ce.exercise.equipment}${ce.previousWeight != null && ce.previousWeight! > 0 ? " • Última vez: ${ce.previousWeight} ${widget.weightUnit}" : ""}',
                                style: const TextStyle(
                                  color: Colors.white54,
                                  fontSize: 11.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                        // Peso opcional usado en esta estación
                        SizedBox(
                          width: 72,
                          child: TextField(
                            controller: ce.weightCtrl,
                            keyboardType: const TextInputType.numberWithOptions(
                                decimal: true),
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                            ),
                            decoration: InputDecoration(
                              isDense: true,
                              contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 6, vertical: 7),
                              hintText: widget.weightUnit,
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        IconButton(
                          tooltip: 'Ver técnica y Maniquí 3D',
                          icon: Icon(
                            ce.showAnimation
                                ? Icons.visibility_off_outlined
                                : Icons.play_circle_outline_rounded,
                            color: color,
                          ),
                          onPressed: () {
                            setState(() {
                              ce.showAnimation = !ce.showAnimation;
                            });
                          },
                        ),
                      ],
                    ),
                    if (ce.showAnimation) ...[
                      const SizedBox(height: 10),
                      ExerciseTechniqueAnimation(
                        exercise: ce.exercise,
                        height: 230,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        ce.exercise.instructions,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ],
                ),
              );
            }),

            const SizedBox(height: 6),
            TextField(
              controller: blk.resultNotesCtrl,
              decoration: const InputDecoration(
                isDense: true,
                labelText: 'Notas o sensaciones del circuito (Opcional)',
                hintText: 'Ej: Ritmo Zona 2-3 constante, trineo con 60kg...',
                prefixIcon: Icon(Icons.edit_note_rounded, size: 19),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    int exerciseCounter = 0;

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.routineDay.dayName,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            Text(
              'Atleta: ${widget.username} • Sesión: ${_formatDuration(_elapsedSeconds)}',
              style: const TextStyle(fontSize: 12, color: Color(0xFFCCFF00)),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: FilledButton.icon(
              onPressed: _finishAndSaveWorkout,
              icon: const Icon(Icons.check_circle_outline),
              label: const Text('Finalizar y Guardar'),
            ),
          ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _blockTrackers.isEmpty
              ? const Center(
                  child: Text('Este día no tiene bloques ni ejercicios configurados.'),
                )
              : ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    if (widget.routineDay.notes.isNotEmpty)
                      Container(
                        margin: const EdgeInsets.only(bottom: 14),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color(0xFF00E5FF).withOpacity(0.12),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: const Color(0xFF00E5FF).withOpacity(0.45),
                          ),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.info_outline_rounded,
                                color: Color(0xFF00E5FF), size: 20),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                widget.routineDay.notes,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ..._blockTrackers.map((blk) {
                      if (blk.block.isCircuit) {
                        return _buildCircuitBlockCard(blk);
                      }

                      // Bloque de Musculación / Fuerza
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(
                                top: 4, bottom: 10, left: 2),
                            child: Row(
                              children: [
                                const Icon(Icons.fitness_center_rounded,
                                    color: Color(0xFFCCFF00), size: 19),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    blk.block.name.toUpperCase(),
                                    style: const TextStyle(
                                      color: Color(0xFFCCFF00),
                                      fontWeight: FontWeight.w900,
                                      fontSize: 14,
                                      letterSpacing: 0.5,
                                    ),
                                  ),
                                ),
                                if (blk.exerciseTrackers.isNotEmpty)
                                  OutlinedButton.icon(
                                    style: OutlinedButton.styleFrom(
                                      foregroundColor: const Color(0xFFCCFF00),
                                      side: BorderSide(
                                        color: const Color(0xFFCCFF00)
                                            .withOpacity(0.65),
                                      ),
                                      visualDensity: VisualDensity.compact,
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 10, vertical: 6),
                                    ),
                                    onPressed: () => _openCircuitPlayer(blk),
                                    icon: const Icon(
                                        Icons.play_arrow_rounded,
                                        size: 16),
                                    label: const Text(
                                      'Iniciar Bloque',
                                      style: TextStyle(
                                        fontSize: 11.5,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                          if (blk.block.notes.isNotEmpty)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 8, left: 2),
                              child: Text(
                                blk.block.notes,
                                style: const TextStyle(
                                    color: Colors.white60, fontSize: 12.5),
                              ),
                            ),
                          ...blk.exerciseTrackers.map((tr) {
                            exerciseCounter++;
                            return _buildStrengthExerciseCard(
                                tr, exerciseCounter);
                          }),
                          const SizedBox(height: 6),
                        ],
                      );
                    }),
                  ],
                ),
    );
  }
}

class _BlockSessionTracker {
  final RoutineBlock block;
  final List<_ExerciseSessionTracker> exerciseTrackers;
  final List<_CircuitExerciseTracker> circuitExercises;
  bool circuitTimerRunning = false;
  int circuitElapsedSeconds = 0;
  int completedRounds = 0;
  bool circuitCompleted = false;
  final TextEditingController resultNotesCtrl = TextEditingController();

  _BlockSessionTracker({
    required this.block,
    required this.exerciseTrackers,
    required this.circuitExercises,
  });
}

class _CircuitExerciseTracker {
  final RoutineExerciseItem routineItem;
  final Exercise exercise;
  final double? previousWeight;
  final TextEditingController weightCtrl;
  bool showAnimation = false;

  _CircuitExerciseTracker({
    required this.routineItem,
    required this.exercise,
    this.previousWeight,
    required this.weightCtrl,
  });
}

class _ExerciseSessionTracker {
  final RoutineExerciseItem routineItem;
  final Exercise exercise;
  final Map<int, WorkoutSetLog> lastSessionSets;
  final WorkoutSetLog? personalRecord;
  final List<_SetEntryController> sets;
  bool showAnimation = false;

  _ExerciseSessionTracker({
    required this.routineItem,
    required this.exercise,
    required this.lastSessionSets,
    this.personalRecord,
    required this.sets,
  });
}

class _SetEntryController {
  final int setNumber;
  final WorkoutSetLog? previousLog;
  final TextEditingController weightCtrl;
  final TextEditingController repsCtrl;
  bool isCompleted;

  _SetEntryController({
    required this.setNumber,
    this.previousLog,
    required this.weightCtrl,
    required this.repsCtrl,
    this.isCompleted = false,
  });
}
