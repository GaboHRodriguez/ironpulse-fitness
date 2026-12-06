import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../models/fitness_models.dart';
import '../services/circuit_sound_service.dart';
import '../widgets/exercise_technique_animation.dart';
import 'routines_screen.dart' show blockTypeColor, blockTypeIcon;

class CircuitRunResult {
  final int elapsedSeconds;
  final int restSeconds;
  final int completedRounds;
  final bool isCompleted;

  const CircuitRunResult({
    required this.elapsedSeconds,
    this.restSeconds = 0,
    required this.completedRounds,
    required this.isCompleted,
  });
}

enum _CircuitPhase {
  ready, // Cuenta regresiva inicial 3-2-1
  work, // Ejecución del ejercicio actual
  transitionRest, // Descanso de 10s entre ejercicios (o descanso HIIT)
  finished, // Circuito finalizado
}

class CircuitPlayerScreen extends StatefulWidget {
  final RoutineBlock block;
  final List<Exercise> exercises;
  final List<RoutineExerciseItem> routineItems;
  final List<String> enteredWeights;
  final String weightUnit;
  final int initialElapsedSeconds;
  final int initialCompletedRounds;

  const CircuitPlayerScreen({
    super.key,
    required this.block,
    required this.exercises,
    required this.routineItems,
    required this.enteredWeights,
    required this.weightUnit,
    this.initialElapsedSeconds = 0,
    this.initialCompletedRounds = 0,
  });

  @override
  State<CircuitPlayerScreen> createState() => _CircuitPlayerScreenState();
}

class _CircuitPlayerScreenState extends State<CircuitPlayerScreen>
    with WidgetsBindingObserver {
  Timer? _ticker;
  bool _isRunning = false;
  bool _soundEnabled = true;

  // Descanso automático entre ejercicio y ejercicio (por defecto 10 segundos)
  int _transitionRestSeconds = 10;

  _CircuitPhase _phase = _CircuitPhase.ready;
  int _phaseRemainingSeconds = 3;
  int _phaseTotalSeconds = 3;

  // Tiempo activo de ejercicio (el descanso es SIEMPRE extra y no descuenta tiempo del circuito)
  int _workElapsedSeconds = 0;
  int _restElapsedSeconds = 0;
  int _completedRounds = 0;
  int _currentExerciseIndex = 0;
  int _pendingNextExerciseIndex = 0;
  bool _pendingIncrementRound = false;

  // Para estaciones por tiempo dentro de Rondas/AMRAP (ej. Battle Ropes 30 seg)
  int? _timedExerciseSeconds;

  int get _exerciseCount => widget.exercises.length;
  String get _blockType => widget.block.blockType;
  int get _totalSessionSeconds => _workElapsedSeconds + _restElapsedSeconds;

  int? get _targetWorkDurationSeconds {
    if (_blockType == 'emom') {
      return (widget.block.durationMinutes ?? 20) * 60;
    }
    if (_blockType == 'amrap') {
      return (widget.block.durationMinutes ?? 15) * 60;
    }
    if (_blockType == 'hiit') {
      final work = widget.block.workSeconds ?? 30;
      final rounds = widget.block.rounds ?? 20;
      return work * rounds;
    }
    return null;
  }

  int get _effectiveHiitRestSeconds {
    final configured = widget.block.restSeconds;
    if (configured != null && configured > 0) return configured;
    return _transitionRestSeconds;
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    // Mantener la pantalla siempre encendida y evitar bloqueo automático durante el circuito
    CircuitSoundService.instance.setKeepScreenOn(true);

    _soundEnabled = CircuitSoundService.instance.soundEnabled;
    _workElapsedSeconds = widget.initialElapsedSeconds;
    _completedRounds = widget.initialCompletedRounds;

    if (_blockType == 'emom' && _exerciseCount > 0 && _workElapsedSeconds > 0) {
      _currentExerciseIndex = (_workElapsedSeconds ~/ 60) % _exerciseCount;
    }

    // Arrancar automáticamente con la cuenta regresiva 3-2-1 estilo PowerUp Timer
    _startReadyCountdown();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      CircuitSoundService.instance.setKeepScreenOn(true);
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    CircuitSoundService.instance.setKeepScreenOn(false);
    _ticker?.cancel();
    super.dispose();
  }

  int? _parseTimedExerciseSeconds(String targetReps) {
    final lower = targetReps.toLowerCase();
    // Ignorar formatos de HIIT compuesto o "Minuto X"
    if (lower.contains('minuto') || lower.contains('/')) return null;
    final segMatch = RegExp(r'(\d+)\s*(seg|s\b|")').firstMatch(lower);
    if (segMatch != null) {
      return int.tryParse(segMatch.group(1)!);
    }
    return null;
  }

  void _startReadyCountdown() {
    _ticker?.cancel();
    setState(() {
      _phase = _CircuitPhase.ready;
      _phaseTotalSeconds = 3;
      _phaseRemainingSeconds = 3;
      _isRunning = true;
    });
    CircuitSoundService.instance.play(CircuitToneType.countdown);
    _startTicker();
  }

  void _startTicker() {
    _ticker?.cancel();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted || !_isRunning) return;
      _onTick();
    });
  }

  void _enterWorkPhase({required int exerciseIndex}) {
    _currentExerciseIndex =
        _exerciseCount > 0 ? (exerciseIndex % _exerciseCount) : 0;
    _phase = _CircuitPhase.work;
    _timedExerciseSeconds = null;

    if (_blockType == 'emom') {
      // Cada estación dura el minuto COMPLETO (hasta el último segundo);
      // el descanso entre ejercicios se suma aparte como tiempo extra.
      final maxWork = _targetWorkDurationSeconds ?? 1200;
      final remainingTotal = maxWork - _workElapsedSeconds;
      final workSec = remainingTotal <= 0 ? 60 : remainingTotal.clamp(1, 60);
      _phaseTotalSeconds = workSec;
      _phaseRemainingSeconds = workSec;
    } else if (_blockType == 'hiit') {
      final workSec = (widget.block.workSeconds ?? 30).clamp(5, 600);
      _phaseTotalSeconds = workSec;
      _phaseRemainingSeconds = workSec;
    } else {
      // AMRAP o Por Rondas: detectar si esta estación tiene tiempo específico (ej. 30 seg)
      if (_currentExerciseIndex < widget.routineItems.length) {
        final parsed = _parseTimedExerciseSeconds(
          widget.routineItems[_currentExerciseIndex].targetReps,
        );
        if (parsed != null && parsed >= 5) {
          _timedExerciseSeconds = parsed;
          _phaseTotalSeconds = parsed;
          _phaseRemainingSeconds = parsed;
        } else {
          _phaseTotalSeconds = 0;
          _phaseRemainingSeconds = 0;
        }
      }
    }

    CircuitSoundService.instance.play(CircuitToneType.go);
  }

  void _enterTransitionRest({
    required int nextExerciseIndex,
    required bool incrementRoundAfterRest,
    int? customRestSeconds,
  }) {
    final restSecs = (customRestSeconds ?? _transitionRestSeconds).clamp(1, 300);
    _pendingNextExerciseIndex =
        _exerciseCount > 0 ? (nextExerciseIndex % _exerciseCount) : 0;
    _pendingIncrementRound = incrementRoundAfterRest;
    _phase = _CircuitPhase.transitionRest;
    _phaseTotalSeconds = restSecs;
    _phaseRemainingSeconds = restSecs;
    CircuitSoundService.instance.play(CircuitToneType.rest);
  }

  void _finishCircuit() {
    _ticker?.cancel();
    _isRunning = false;
    _phase = _CircuitPhase.finished;
    _phaseRemainingSeconds = 0;
    CircuitSoundService.instance.play(CircuitToneType.finish);
  }

  void _onTick() {
    setState(() {
      // 1. Fase de Preparación inicial (3 - 2 - 1 - ¡YA!)
      if (_phase == _CircuitPhase.ready) {
        _phaseRemainingSeconds--;
        if (_phaseRemainingSeconds > 0) {
          CircuitSoundService.instance.play(CircuitToneType.countdown);
        } else {
          _enterWorkPhase(exerciseIndex: _currentExerciseIndex);
        }
        return;
      }

      if (_phase == _CircuitPhase.finished) {
        _ticker?.cancel();
        _isRunning = false;
        return;
      }

      // 2. Administrar fase actual: TRABAJO (suma al tiempo del circuito) vs DESCANSO EXTRA
      if (_phase == _CircuitPhase.work) {
        _workElapsedSeconds++;

        // Verificar límite total de tiempo de ejercicio en EMOM o AMRAP
        // (cuenta hasta el último segundo del ejercicio; el descanso es siempre extra)
        final maxWork = _targetWorkDurationSeconds;
        if ((_blockType == 'emom' || _blockType == 'amrap') && maxWork != null) {
          final workRemaining = maxWork - _workElapsedSeconds;
          if (workRemaining <= 0) {
            if (_blockType == 'emom' && _exerciseCount > 0) {
              _completedRounds =
                  (_workElapsedSeconds ~/ 60) ~/ _exerciseCount;
            }
            _finishCircuit();
            return;
          }
          // En AMRAP avisar con pitidos 3-2-1 antes de llegar al último segundo del circuito
          if (_blockType == 'amrap' &&
              _timedExerciseSeconds == null &&
              workRemaining <= 3) {
            CircuitSoundService.instance.play(CircuitToneType.countdown);
          }
        }

        if (_blockType == 'emom') {
          _phaseRemainingSeconds--;
          if (_phaseRemainingSeconds > 0 && _phaseRemainingSeconds <= 3) {
            CircuitSoundService.instance.play(CircuitToneType.countdown);
          } else if (_phaseRemainingSeconds <= 0) {
            final nextIdx =
                _exerciseCount > 0 ? (_currentExerciseIndex + 1) % _exerciseCount : 0;
            final wrapped = _exerciseCount > 0 && nextIdx == 0;
            if (_transitionRestSeconds > 0) {
              _enterTransitionRest(
                nextExerciseIndex: nextIdx,
                incrementRoundAfterRest: wrapped,
              );
            } else {
              if (wrapped) _completedRounds++;
              _enterWorkPhase(exerciseIndex: nextIdx);
            }
          }
        } else if (_blockType == 'hiit') {
          _phaseRemainingSeconds--;
          if (_phaseRemainingSeconds > 0 && _phaseRemainingSeconds <= 3) {
            CircuitSoundService.instance.play(CircuitToneType.countdown);
          } else if (_phaseRemainingSeconds <= 0) {
            final targetRounds = widget.block.rounds ?? 20;
            final nextCompleted = _completedRounds + 1;
            if (nextCompleted >= targetRounds) {
              _completedRounds = targetRounds;
              _finishCircuit();
            } else {
              final nextIdx = _exerciseCount > 0
                  ? (_currentExerciseIndex + 1) % _exerciseCount
                  : 0;
              _enterTransitionRest(
                nextExerciseIndex: nextIdx,
                incrementRoundAfterRest: true,
                customRestSeconds: _effectiveHiitRestSeconds,
              );
            }
          }
        } else if (_timedExerciseSeconds != null) {
          // Estación con duración definida dentro de Rondas o AMRAP (ej. 30 seg Battle Ropes)
          _phaseRemainingSeconds--;
          if (_phaseRemainingSeconds > 0 && _phaseRemainingSeconds <= 3) {
            CircuitSoundService.instance.play(CircuitToneType.countdown);
          } else if (_phaseRemainingSeconds <= 0) {
            _advanceToNextExerciseWithRest();
          }
        }
      } else if (_phase == _CircuitPhase.transitionRest) {
        // El descanso es tiempo EXTRA: pausa el contador de ejercicio y suma aparte
        _restElapsedSeconds++;
        _phaseRemainingSeconds--;
        if (_phaseRemainingSeconds > 0 && _phaseRemainingSeconds <= 3) {
          CircuitSoundService.instance.play(CircuitToneType.countdown);
        } else if (_phaseRemainingSeconds <= 0) {
          if (_pendingIncrementRound) {
            _completedRounds++;
          }
          if (_blockType == 'rounds' &&
              widget.block.rounds != null &&
              _completedRounds >= widget.block.rounds!) {
            _finishCircuit();
            return;
          }
          _enterWorkPhase(exerciseIndex: _pendingNextExerciseIndex);
        }
      }
    });
  }

  /// Avanza al siguiente ejercicio de la serie dejando el descanso de 10 segundos
  void _advanceToNextExerciseWithRest() {
    if (_phase == _CircuitPhase.finished) return;

    // Si estamos en descanso, saltar el descanso y comenzar YA el siguiente ejercicio
    if (_phase == _CircuitPhase.transitionRest) {
      if (_pendingIncrementRound) {
        _completedRounds++;
      }
      if (_blockType == 'rounds' &&
          widget.block.rounds != null &&
          _completedRounds >= widget.block.rounds!) {
        _finishCircuit();
        return;
      }
      _enterWorkPhase(exerciseIndex: _pendingNextExerciseIndex);
      if (!_isRunning) {
        _isRunning = true;
        _startTicker();
      }
      return;
    }

    final nextIdx =
        _exerciseCount > 0 ? (_currentExerciseIndex + 1) % _exerciseCount : 0;
    final finishedRound =
        _exerciseCount <= 1 || (_currentExerciseIndex + 1 >= _exerciseCount);

    // Si era el último ejercicio de la última ronda en modo "Por Rondas", terminar directamente
    if (_blockType == 'rounds' &&
        finishedRound &&
        widget.block.rounds != null &&
        (_completedRounds + 1) >= widget.block.rounds!) {
      _completedRounds = widget.block.rounds!;
      _finishCircuit();
      return;
    }

    if (!_isRunning) {
      _isRunning = true;
      _startTicker();
    }

    if (_transitionRestSeconds > 0) {
      _enterTransitionRest(
        nextExerciseIndex: nextIdx,
        incrementRoundAfterRest: finishedRound,
      );
    } else {
      if (finishedRound) _completedRounds++;
      _enterWorkPhase(exerciseIndex: nextIdx);
    }
  }

  void _togglePlayPause() {
    if (_phase == _CircuitPhase.finished) {
      _resetCircuit();
      return;
    }
    setState(() {
      _isRunning = !_isRunning;
      if (_isRunning) {
        _startTicker();
      } else {
        _ticker?.cancel();
      }
    });
  }

  void _resetCircuit() {
    _ticker?.cancel();
    setState(() {
      _workElapsedSeconds = 0;
      _restElapsedSeconds = 0;
      _completedRounds = 0;
      _currentExerciseIndex = 0;
      _pendingNextExerciseIndex = 0;
      _pendingIncrementRound = false;
    });
    _startReadyCountdown();
  }

  void _cycleRestSeconds() {
    const options = [10, 15, 20, 30, 5];
    final currentIdx = options.indexOf(_transitionRestSeconds);
    final nextVal = options[(currentIdx + 1) % options.length];
    setState(() {
      _transitionRestSeconds = nextVal;
    });
  }

  void _closeAndReturn() {
    _ticker?.cancel();
    CircuitSoundService.instance.setKeepScreenOn(false);
    Navigator.pop(
      context,
      CircuitRunResult(
        elapsedSeconds: _workElapsedSeconds,
        restSeconds: _restElapsedSeconds,
        completedRounds: _completedRounds,
        isCompleted: _phase == _CircuitPhase.finished ||
            (_blockType == 'rounds' &&
                widget.block.rounds != null &&
                _completedRounds >= widget.block.rounds!),
      ),
    );
  }

  String _formatMMSS(int secs) {
    final s = secs < 0 ? 0 : secs;
    final m = (s ~/ 60).toString().padLeft(2, '0');
    final r = (s % 60).toString().padLeft(2, '0');
    return '$m:$r';
  }

  /// Progreso (0.0 a 1.0) para llenar el perímetro semicircular superior
  double _computeArcProgress() {
    if (_phase == _CircuitPhase.finished) return 1.0;
    if (_phase == _CircuitPhase.ready) {
      return ((3 - _phaseRemainingSeconds) / 3.0).clamp(0.05, 1.0);
    }
    if (_phase == _CircuitPhase.transitionRest && _phaseTotalSeconds > 0) {
      return ((_phaseTotalSeconds - _phaseRemainingSeconds) /
              _phaseTotalSeconds)
          .clamp(0.0, 1.0);
    }
    // En fase de trabajo: mostrar progreso del tiempo activo de ejercicio
    final targetWork = _targetWorkDurationSeconds;
    if (targetWork != null && targetWork > 0) {
      return (_workElapsedSeconds / targetWork).clamp(0.0, 1.0);
    }
    // En modo Por Rondas sin límite fijo: completar el semicírculo cada 60s o por estación/ronda
    if (_timedExerciseSeconds != null && _phaseTotalSeconds > 0) {
      return ((_phaseTotalSeconds - _phaseRemainingSeconds) /
              _phaseTotalSeconds)
          .clamp(0.0, 1.0);
    }
    if (_blockType == 'rounds' &&
        widget.block.rounds != null &&
        widget.block.rounds! > 0 &&
        _exerciseCount > 0) {
      final totalSteps = widget.block.rounds! * _exerciseCount;
      final doneSteps = _completedRounds * _exerciseCount + _currentExerciseIndex;
      // Combinar progreso de pasos + segundos para que siempre avance visualmente
      final stepBase = doneSteps / totalSteps;
      final pulse = ((_workElapsedSeconds % 60) / 60.0) * (1.0 / totalSteps);
      return (stepBase + pulse).clamp(0.03, 1.0);
    }
    return ((_workElapsedSeconds % 60) / 60.0).clamp(0.03, 1.0);
  }

  Color _currentPhaseColor() {
    switch (_phase) {
      case _CircuitPhase.ready:
        return const Color(0xFFFF9100);
      case _CircuitPhase.transitionRest:
        return const Color(0xFF00E5FF);
      case _CircuitPhase.finished:
        return const Color(0xFF69F0AE);
      case _CircuitPhase.work:
        return blockTypeColor(_blockType);
    }
  }

  String _currentPhaseLabel() {
    switch (_phase) {
      case _CircuitPhase.ready:
        return '¡PREPÁRATE! INICIA EN ${_phaseRemainingSeconds}s';
      case _CircuitPhase.transitionRest:
        return 'DESCANSO EXTRA • ${_phaseRemainingSeconds}s';
      case _CircuitPhase.finished:
        return '¡CIRCUITO COMPLETADO!';
      case _CircuitPhase.work:
        if (_blockType == 'emom') {
          final totalMins = widget.block.durationMinutes ?? 20;
          final curMin = ((_workElapsedSeconds ~/ 60) + 1).clamp(1, totalMins);
          return 'TRABAJO • MINUTO $curMin/$totalMins (Restan ${_phaseRemainingSeconds}s)';
        } else if (_blockType == 'hiit') {
          final targetR = widget.block.rounds ?? 20;
          final curR = (_completedRounds + 1).clamp(1, targetR);
          return 'SPRINT / TRABAJO • RONDA $curR/$targetR (${_phaseRemainingSeconds}s)';
        } else if (_blockType == 'amrap') {
          final targetSecs = _targetWorkDurationSeconds ?? 900;
          final left = (targetSecs - _workElapsedSeconds).clamp(0, targetSecs);
          return 'AMRAP • RONDAS: $_completedRounds  |  Restan ${_formatMMSS(left)}';
        } else {
          final targetR = widget.block.rounds ?? 4;
          final curR = (_completedRounds + 1).clamp(1, targetR);
          final timedStr = _timedExerciseSeconds != null
              ? ' • Restan ${_phaseRemainingSeconds}s'
              : '';
          return 'RONDA $curR / $targetR$timedStr';
        }
    }
  }

  @override
  Widget build(BuildContext context) {
    final phaseColor = _currentPhaseColor();
    final arcProgress = _computeArcProgress();

    // Determinar qué ejercicio mostrar en la mitad inferior:
    // En descanso de 10s, previsualizamos el SIGUIENTE ejercicio para que el atleta se prepare
    final displayIdx = _phase == _CircuitPhase.transitionRest
        ? _pendingNextExerciseIndex
        : _currentExerciseIndex;
    final hasExercises = _exerciseCount > 0;
    final Exercise? displayExercise = hasExercises
        ? widget.exercises[displayIdx.clamp(0, _exerciseCount - 1)]
        : null;
    final RoutineExerciseItem? displayItem =
        hasExercises && displayIdx < widget.routineItems.length
            ? widget.routineItems[displayIdx]
            : null;
    final String displayWeight =
        hasExercises && displayIdx < widget.enteredWeights.length
            ? widget.enteredWeights[displayIdx].trim()
            : '';

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _closeAndReturn();
      },
      child: Scaffold(
        backgroundColor: const Color(0xFF0A0E16),
        appBar: AppBar(
          backgroundColor: const Color(0xFF0F1522),
          leading: IconButton(
            tooltip: 'Guardar y volver a la sesión',
            icon: const Icon(Icons.arrow_back_rounded),
            onPressed: _closeAndReturn,
          ),
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.block.name,
                style: const TextStyle(
                  fontSize: 15.5,
                  fontWeight: FontWeight.w800,
                ),
                overflow: TextOverflow.ellipsis,
              ),
              Text(
                widget.block.typeBadgeLabel,
                style: TextStyle(
                  fontSize: 11.5,
                  color: blockTypeColor(_blockType),
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          actions: [
            // Chip para ver o ajustar el descanso entre ejercicios (por defecto 10s)
            if (_blockType != 'hiit')
              Padding(
                padding: const EdgeInsets.only(right: 4),
                child: ActionChip(
                  visualDensity: VisualDensity.compact,
                  backgroundColor: const Color(0xFF00E5FF).withOpacity(0.14),
                  side: BorderSide(
                    color: const Color(0xFF00E5FF).withOpacity(0.5),
                  ),
                  avatar: const Icon(
                    Icons.hourglass_bottom_rounded,
                    size: 14,
                    color: Color(0xFF00E5FF),
                  ),
                  label: Text(
                    'Desc: ${_transitionRestSeconds}s',
                    style: const TextStyle(
                      color: Color(0xFF00E5FF),
                      fontWeight: FontWeight.bold,
                      fontSize: 11.5,
                    ),
                  ),
                  onPressed: _cycleRestSeconds,
                ),
              ),
            IconButton(
              tooltip: _soundEnabled
                  ? 'Sonido PowerUp activado (tocar para silenciar)'
                  : 'Sonido silenciado (tocar para activar)',
              icon: Icon(
                _soundEnabled
                    ? Icons.volume_up_rounded
                    : Icons.volume_off_rounded,
                color: _soundEnabled ? const Color(0xFFCCFF00) : Colors.white38,
              ),
              onPressed: () {
                setState(() {
                  _soundEnabled = !_soundEnabled;
                  CircuitSoundService.instance.soundEnabled = _soundEnabled;
                });
                if (_soundEnabled) {
                  CircuitSoundService.instance.play(CircuitToneType.countdown);
                }
              },
            ),
          ],
        ),
        body: Column(
          children: [
            // =================================================================
            // MITAD SUPERIOR (50%): PERÍMETRO SEMICIRCULAR + CONTADOR CENTRAL
            // =================================================================
            Expanded(
              flex: 1,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: const Alignment(0, 0.25),
                    radius: 1.0,
                    colors: [
                      phaseColor.withOpacity(0.13),
                      const Color(0xFF0A0E16),
                    ],
                  ),
                ),
                child: Column(
                  children: [
                    // Etiqueta de fase actual (Trabajo / Descanso 10s / Prepárate)
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 5),
                      decoration: BoxDecoration(
                        color: phaseColor.withOpacity(0.16),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: phaseColor.withOpacity(0.65),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            _phase == _CircuitPhase.transitionRest
                                ? Icons.self_improvement_rounded
                                : (_phase == _CircuitPhase.finished
                                    ? Icons.emoji_events_rounded
                                    : blockTypeIcon(_blockType)),
                            size: 15,
                            color: phaseColor,
                          ),
                          const SizedBox(width: 6),
                          Flexible(
                            child: Text(
                              _currentPhaseLabel(),
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: phaseColor,
                                fontWeight: FontWeight.w900,
                                fontSize: 12,
                                letterSpacing: 0.4,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Perímetro semicircular + Contador en el centro del círculo
                    Expanded(
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          final gaugeW = math.min(constraints.maxWidth, 340.0);
                          final gaugeH = constraints.maxHeight;
                          return Center(
                            child: SizedBox(
                              width: gaugeW,
                              height: gaugeH,
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  Positioned.fill(
                                    child: CustomPaint(
                                      painter: _SemicircleTimerPainter(
                                        progress: arcProgress,
                                        activeColor: phaseColor,
                                      ),
                                    ),
                                  ),
                                  // Contador central del tiempo transcurrido (y cuenta regresiva si está en 10s / 3-2-1)
                                  Padding(
                                    padding: EdgeInsets.only(
                                      top: gaugeH * 0.16,
                                    ),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          _phase == _CircuitPhase.ready
                                              ? 'INICIANDO'
                                              : (_phase ==
                                                      _CircuitPhase
                                                          .transitionRest
                                                  ? 'DESCANSO EXTRA'
                                                  : 'TIEMPO DE EJERCICIO'),
                                          style: const TextStyle(
                                            color: Colors.white60,
                                            fontSize: 10.5,
                                            fontWeight: FontWeight.w800,
                                            letterSpacing: 1.1,
                                          ),
                                        ),
                                        const SizedBox(height: 2),
                                        FittedBox(
                                          fit: BoxFit.scaleDown,
                                          child: Text(
                                            _phase == _CircuitPhase.ready
                                                ? '00:0$_phaseRemainingSeconds'
                                                : (_phase ==
                                                        _CircuitPhase
                                                            .transitionRest
                                                    ? _formatMMSS(
                                                        _phaseRemainingSeconds)
                                                    : _formatMMSS(
                                                        _workElapsedSeconds)),
                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontSize: 52,
                                              height: 1.05,
                                              fontWeight: FontWeight.w900,
                                              fontFeatures: [
                                                FontFeature.tabularFigures(),
                                              ],
                                            ),
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          _phase == _CircuitPhase.transitionRest
                                              ? 'Ejercicio: ${_formatMMSS(_workElapsedSeconds)}  •  Total: ${_formatMMSS(_totalSessionSeconds)}'
                                              : (_phase == _CircuitPhase.finished
                                                  ? 'Ej.: ${_formatMMSS(_workElapsedSeconds)} + Desc.: ${_formatMMSS(_restElapsedSeconds)} (${_formatMMSS(_totalSessionSeconds)})'
                                                  : (_targetWorkDurationSeconds !=
                                                          null
                                                      ? 'Meta ej.: ${_formatMMSS(_targetWorkDurationSeconds!)}${_restElapsedSeconds > 0 ? '  •  +${_formatMMSS(_restElapsedSeconds)} desc.' : ''}'
                                                      : 'Rondas: $_completedRounds${_restElapsedSeconds > 0 ? '  •  +${_formatMMSS(_restElapsedSeconds)} desc.' : ''}')),
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            color: phaseColor,
                                            fontSize: 11.5,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),

                    // Controles inferiores de la mitad superior
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      alignment: WrapAlignment.center,
                      children: [
                        FilledButton.icon(
                          style: FilledButton.styleFrom(
                            backgroundColor: _isRunning
                                ? Colors.orangeAccent
                                : phaseColor,
                            foregroundColor: Colors.black,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 10),
                          ),
                          onPressed: _togglePlayPause,
                          icon: Icon(
                            _phase == _CircuitPhase.finished
                                ? Icons.replay_rounded
                                : (_isRunning
                                    ? Icons.pause_rounded
                                    : Icons.play_arrow_rounded),
                          ),
                          label: Text(
                            _phase == _CircuitPhase.finished
                                ? 'Repetir'
                                : (_isRunning ? 'Pausar' : 'Reanudar'),
                          ),
                        ),
                        if (_phase != _CircuitPhase.finished &&
                            _phase != _CircuitPhase.ready)
                          FilledButton.tonalIcon(
                            style: FilledButton.styleFrom(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 14, vertical: 10),
                            ),
                            onPressed: _advanceToNextExerciseWithRest,
                            icon: Icon(
                              _phase == _CircuitPhase.transitionRest
                                  ? Icons.skip_next_rounded
                                  : Icons.navigate_next_rounded,
                            ),
                            label: Text(
                              _phase == _CircuitPhase.transitionRest
                                  ? 'Saltar Descanso'
                                  : 'Siguiente (${_transitionRestSeconds}s desc.)',
                            ),
                          ),
                        IconButton(
                          tooltip: 'Reiniciar circuito',
                          icon: const Icon(Icons.replay_rounded,
                              color: Colors.white60),
                          onPressed: _resetCircuit,
                        ),
                        OutlinedButton.icon(
                          style: OutlinedButton.styleFrom(
                            foregroundColor: const Color(0xFFCCFF00),
                            side: const BorderSide(color: Color(0xFFCCFF00)),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 10),
                          ),
                          onPressed: _closeAndReturn,
                          icon: const Icon(Icons.check_rounded, size: 18),
                          label: const Text('Finalizar'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // Separador luminoso central dividiendo exactamente las dos mitades
            Container(
              height: 2,
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.transparent,
                    phaseColor.withOpacity(0.8),
                    Colors.transparent,
                  ],
                ),
              ),
            ),

            // =================================================================
            // MITAD INFERIOR (50%): NOMBRE DE LA ACTIVIDAD + ANIMACIÓN 3D
            // =================================================================
            Expanded(
              flex: 1,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
                color: const Color(0xFF0E1420),
                child: displayExercise == null
                    ? const Center(
                        child: Text(
                          'No hay ejercicios asignados a este circuito.',
                          style: TextStyle(color: Colors.white60),
                        ),
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Encabezado de la actividad actual (o siguiente durante el descanso de 10s)
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color: phaseColor.withOpacity(0.18),
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    color: phaseColor.withOpacity(0.6),
                                  ),
                                ),
                                child: Text(
                                  _phase == _CircuitPhase.transitionRest
                                      ? 'A CONTINUACIÓN (${displayIdx + 1}/$_exerciseCount)'
                                      : 'ACTIVIDAD ${displayIdx + 1}/$_exerciseCount',
                                  style: TextStyle(
                                    color: phaseColor,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              if (displayItem != null)
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: Colors.white10,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Text(
                                    displayItem.targetReps,
                                    style: const TextStyle(
                                      color: Color(0xFFCCFF00),
                                      fontSize: 11.5,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ),
                              if (displayWeight.isNotEmpty) ...[
                                const SizedBox(width: 6),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF00E5FF)
                                        .withOpacity(0.15),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Text(
                                    '$displayWeight ${widget.weightUnit}',
                                    style: const TextStyle(
                                      color: Color(0xFF00E5FF),
                                      fontSize: 11.5,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          ),
                          const SizedBox(height: 6),
                          Text(
                            displayExercise.name,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 19,
                              fontWeight: FontWeight.w900,
                              height: 1.15,
                            ),
                          ),
                          const SizedBox(height: 8),
                          // Animación 3D del ejercicio ocupando todo el resto de la mitad inferior
                          Expanded(
                            child: LayoutBuilder(
                              builder: (ctx, box) {
                                return ExerciseTechniqueAnimation(
                                  key: ValueKey(
                                      'circuit_ex_${displayExercise.id}_${displayExercise.name}'),
                                  exercise: displayExercise,
                                  height: box.maxHeight,
                                  showControls: true,
                                );
                              },
                            ),
                          ),
                        ],
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Pinta el perímetro semicircular superior con marcas de reloj, brillo neón y punto líder
class _SemicircleTimerPainter extends CustomPainter {
  final double progress; // 0.0 -> 1.0
  final Color activeColor;

  _SemicircleTimerPainter({
    required this.progress,
    required this.activeColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final strokeW = 14.0;
    final radius = math.min(size.width * 0.44, size.height * 0.78);
    // Centro ubicado hacia la parte inferior del contenedor para formar un arco semicircular amplio
    final center = Offset(size.width * 0.5, size.height * 0.76);
    final rect = Rect.fromCircle(center: center, radius: radius);

    // Arco semicircular de 200° (de 170° a 370°, centrado arriba)
    const double startAngle = math.pi * 0.94;
    const double totalSweep = math.pi * 1.12;

    // 1. Marcas de graduación alrededor del perímetro exterior
    final tickPaint = Paint()
      ..color = Colors.white24
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round;
    const int tickCount = 24;
    for (int i = 0; i <= tickCount; i++) {
      final a = startAngle + totalSweep * (i / tickCount);
      final isMajor = i % 6 == 0;
      final rIn = radius + (isMajor ? 10 : 12);
      final rOut = radius + (isMajor ? 18 : 16);
      canvas.drawLine(
        Offset(center.dx + math.cos(a) * rIn, center.dy + math.sin(a) * rIn),
        Offset(center.dx + math.cos(a) * rOut, center.dy + math.sin(a) * rOut),
        isMajor
            ? (Paint()
              ..color = activeColor.withOpacity(0.55)
              ..strokeWidth = 2.2
              ..strokeCap = StrokeCap.round)
            : tickPaint,
      );
    }

    // 2. Pista semicircular de fondo
    canvas.drawArc(
      rect,
      startAngle,
      totalSweep,
      false,
      Paint()
        ..color = const Color(0xFF1D273B)
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeW
        ..strokeCap = StrokeCap.round,
    );

    final clamped = progress.clamp(0.0, 1.0);
    if (clamped > 0.005) {
      final sweep = totalSweep * clamped;

      // 3. Resplandor neón detrás del arco activo
      canvas.drawArc(
        rect,
        startAngle,
        sweep,
        false,
        Paint()
          ..color = activeColor.withOpacity(0.32)
          ..style = PaintingStyle.stroke
          ..strokeWidth = strokeW + 8
          ..strokeCap = StrokeCap.round
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8),
      );

      // 4. Arco semicircular activo de tiempo transcurrido
      canvas.drawArc(
        rect,
        startAngle,
        sweep,
        false,
        Paint()
          ..shader = SweepGradient(
            startAngle: startAngle,
            endAngle: startAngle + totalSweep,
            colors: [
              activeColor.withOpacity(0.65),
              activeColor,
              Colors.white,
            ],
            stops: const [0.0, 0.85, 1.0],
          ).createShader(rect)
          ..style = PaintingStyle.stroke
          ..strokeWidth = strokeW
          ..strokeCap = StrokeCap.round,
      );

      // 5. Punto luminoso en el extremo del perímetro
      final tipAngle = startAngle + sweep;
      final tip = Offset(
        center.dx + math.cos(tipAngle) * radius,
        center.dy + math.sin(tipAngle) * radius,
      );
      canvas.drawCircle(tip, strokeW * 0.56, Paint()..color = Colors.white);
      canvas.drawCircle(
        tip,
        strokeW * 0.32,
        Paint()..color = activeColor,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _SemicircleTimerPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.activeColor != activeColor;
  }
}
