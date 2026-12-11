import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../data/exercise_catalog_seed.dart';
import '../models/fitness_models.dart';
import '../services/circuit_sound_service.dart';
import '../services/database_service.dart';
import '../services/routine_share_service.dart';
import 'exercises_catalog_screen.dart';
import 'workout_session_screen.dart';

Color blockTypeColor(String blockType) {
  switch (blockType) {
    case 'emom':
      return const Color(0xFF00E5FF);
    case 'amrap':
      return const Color(0xFFFF9100);
    case 'rounds':
      return const Color(0xFFE040FB);
    case 'hiit':
      return const Color(0xFFFF5252);
    case 'strength':
    default:
      return const Color(0xFFCCFF00);
  }
}

IconData blockTypeIcon(String blockType) {
  switch (blockType) {
    case 'emom':
      return Icons.timer_rounded;
    case 'amrap':
      return Icons.all_inclusive_rounded;
    case 'rounds':
      return Icons.repeat_rounded;
    case 'hiit':
      return Icons.local_fire_department_rounded;
    case 'strength':
    default:
      return Icons.fitness_center_rounded;
  }
}

class RoutinesScreen extends StatefulWidget {
  final String username;
  final String weightUnit;
  final VoidCallback onDataChanged;

  const RoutinesScreen({
    super.key,
    required this.username,
    required this.weightUnit,
    required this.onDataChanged,
  });

  @override
  State<RoutinesScreen> createState() => _RoutinesScreenState();
}

class _RoutinesScreenState extends State<RoutinesScreen> {
  List<Routine> _routines = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadRoutines();
  }

  Future<void> _loadRoutines() async {
    setState(() => _loading = true);
    final list = await DatabaseService.instance.getAllRoutines();
    if (mounted) {
      setState(() {
        _routines = list;
        _loading = false;
      });
    }
  }

  Future<void> _openRoutineEditor({Routine? existingRoutine}) async {
    final saved = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => RoutineEditorScreen(existingRoutine: existingRoutine),
      ),
    );
    if (saved == true) {
      await _loadRoutines();
      widget.onDataChanged();
    }
  }

  Future<void> _showPresetTemplatesModal() async {
    final templates = ExerciseCatalogSeed.getPresetRoutineTemplates();
    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF131926),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.78,
        minChildSize: 0.5,
        maxChildSize: 0.94,
        builder: (ctx, scrollCtrl) => ListView(
          controller: scrollCtrl,
          padding: const EdgeInsets.all(20),
          children: [
            const Text(
              'Plantillas de Rutinas Prearmadas',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Hola ${widget.username}, puedes importar rutinas clásicas de musculación o planes híbridos con bloques de fuerza + circuitos (EMOM, AMRAP, Rondas y HIIT).',
              style: const TextStyle(color: Colors.white70, fontSize: 13.5),
            ),
            const SizedBox(height: 16),
            ...templates.map((tpl) {
              final daysList = tpl['days'] as List<dynamic>;
              final hasBlocks = daysList.any((d) => d['blocks'] != null);
              return Card(
                margin: const EdgeInsets.only(bottom: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                  side: BorderSide(
                    color: hasBlocks
                        ? const Color(0xFF00E5FF).withOpacity(0.65)
                        : const Color(0xFF28344B),
                    width: hasBlocks ? 1.5 : 1.0,
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        alignment: WrapAlignment.spaceBetween,
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color:
                                      const Color(0xFFCCFF00).withOpacity(0.18),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  '${tpl['days_per_week']} Días / Semana',
                                  style: const TextStyle(
                                    color: Color(0xFFCCFF00),
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                              if (hasBlocks) ...[
                                const SizedBox(width: 6),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF00E5FF)
                                        .withOpacity(0.18),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: const Text(
                                    'BLOQUES + CIRCUITOS',
                                    style: TextStyle(
                                      color: Color(0xFF00E5FF),
                                      fontWeight: FontWeight.w800,
                                      fontSize: 11,
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          ),
                          FilledButton.icon(
                            onPressed: () async {
                              Navigator.pop(ctx);
                              await DatabaseService.instance
                                  .importPresetTemplate(tpl);
                              await _loadRoutines();
                              widget.onDataChanged();
                              if (mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      '¡Rutina "${tpl['name']}" importada para ${widget.username}!',
                                    ),
                                  ),
                                );
                              }
                            },
                            icon: const Icon(Icons.download_done_rounded,
                                size: 18),
                            label: const Text('Usar esta Rutina'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        tpl['name'] as String,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        tpl['description'] as String,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: daysList.map((d) {
                          return Chip(
                            visualDensity: VisualDensity.compact,
                            label: Text(
                              d['day_name'] as String,
                              style: const TextStyle(fontSize: 11.5),
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  Future<void> _showCopyRoutineToStudentDialog(Routine routine) async {
    final allUsers = await DatabaseService.instance.getAllUsers();
    final otherUsers = allUsers
        .where((u) => u.username.toLowerCase() != widget.username.toLowerCase())
        .toList();

    final newStudentCtrl = TextEditingController();
    String newStudentUnit = widget.weightUnit;
    String newStudentGender = 'male';

    if (!mounted) return;

    await showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          backgroundColor: const Color(0xFF161D2B),
          title: Text('Asignar "${routine.name}" a otro Alumno'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (otherUsers.isNotEmpty) ...[
                  const Text(
                    'Selecciona un alumno registrado para copiarle esta rutina:',
                    style: TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                  const SizedBox(height: 10),
                  ...otherUsers.map((u) {
                    return Card(
                      margin: const EdgeInsets.only(bottom: 8),
                      child: ListTile(
                        dense: true,
                        leading: Icon(
                          u.isFemale ? Icons.female_rounded : Icons.male_rounded,
                          color: const Color(0xFFCCFF00),
                        ),
                        title: Text(
                          '${u.username} (${u.genderLabel} · ${u.weightUnit})',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        trailing: FilledButton.tonal(
                          onPressed: () async {
                            if (u.id == null) return;
                            await DatabaseService.instance
                                .copyRoutineToUser(routine, u.id!);
                            if (ctx.mounted) Navigator.pop(ctx);
                            if (mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Rutina "${routine.name}" copiada al alumno ${u.username}.',
                                  ),
                                ),
                              );
                            }
                          },
                          child: const Text('Asignar'),
                        ),
                      ),
                    );
                  }),
                  const Divider(height: 24),
                ],
                const Text(
                  'O crea un nuevo alumno y asígnale esta rutina directamente:',
                  style: TextStyle(
                    color: Color(0xFF00E5FF),
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: newStudentCtrl,
                  textCapitalization: TextCapitalization.words,
                  decoration: const InputDecoration(
                    labelText: 'Nombre o Alias del Nuevo Alumno',
                    hintText: 'Ej: Lucas, Valeria...',
                    prefixIcon: Icon(Icons.person_add_alt_1_rounded),
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Sexo (Maniquí 3D):',
                      style: TextStyle(color: Colors.white70),
                    ),
                    SegmentedButton<String>(
                      segments: const [
                        ButtonSegment(
                          value: 'male',
                          icon: Icon(Icons.male_rounded, size: 16),
                          label: Text('Varón'),
                        ),
                        ButtonSegment(
                          value: 'female',
                          icon: Icon(Icons.female_rounded, size: 16),
                          label: Text('Mujer'),
                        ),
                      ],
                      selected: {newStudentGender},
                      onSelectionChanged: (s) {
                        setDialogState(() => newStudentGender = s.first);
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Unidad:',
                      style: TextStyle(color: Colors.white70),
                    ),
                    SegmentedButton<String>(
                      segments: const [
                        ButtonSegment(value: 'kg', label: Text('KG')),
                        ButtonSegment(value: 'lb', label: Text('LB')),
                      ],
                      selected: {newStudentUnit},
                      onSelectionChanged: (s) {
                        setDialogState(() => newStudentUnit = s.first);
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cerrar'),
            ),
            FilledButton.icon(
              onPressed: () async {
                final clean = newStudentCtrl.text.trim();
                if (clean.isEmpty) return;
                final currentUser =
                    await DatabaseService.instance.getUserProfile();
                final createdUser =
                    await DatabaseService.instance.createOrSelectUser(
                  clean,
                  weightUnit: newStudentUnit,
                  gender: newStudentGender,
                );
                if (createdUser.id != null) {
                  await DatabaseService.instance
                      .copyRoutineToUser(routine, createdUser.id!);
                }
                if (currentUser?.id != null) {
                  await DatabaseService.instance
                      .switchActiveUser(currentUser!.id!);
                }
                widget.onDataChanged();
                if (ctx.mounted) Navigator.pop(ctx);
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'Alumno "$clean" creado con la rutina "${routine.name}" asignada.',
                      ),
                    ),
                  );
                }
              },
              icon: const Icon(Icons.person_add_alt_1_rounded, size: 18),
              label: const Text('Crear Alumno y Asignar'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _confirmDeleteRoutine(Routine routine) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF161D2B),
        title: const Text('Eliminar Rutina Semanal'),
        content: Text(
          '¿Seguro que deseas eliminar la rutina "${routine.name}", ${widget.username}? '
          'Tus registros históricos de pesos seguirán guardados.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.redAccent),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );

    if (confirm == true && routine.id != null) {
      await DatabaseService.instance.deleteRoutine(routine.id!);
      await _loadRoutines();
      widget.onDataChanged();
    }
  }

  Future<void> _updateRoutineBlockExercises({
    required Routine routine,
    required int dayIndex,
    required int blockIndex,
    required List<RoutineExerciseItem> updatedExercises,
  }) async {
    final updatedDays = <RoutineDay>[];
    for (int d = 0; d < routine.days.length; d++) {
      final day = routine.days[d];
      if (d != dayIndex) {
        updatedDays.add(day);
        continue;
      }
      final blocks = List<RoutineBlock>.from(day.effectiveBlocks);
      final targetBlk = blocks[blockIndex];
      final reindexed = <RoutineExerciseItem>[
        for (int i = 0; i < updatedExercises.length; i++)
          RoutineExerciseItem(
            exerciseId: updatedExercises[i].exerciseId,
            orderIndex: i,
            targetSets: updatedExercises[i].targetSets,
            targetReps: updatedExercises[i].targetReps,
            notes: updatedExercises[i].notes,
            exercise: updatedExercises[i].exercise,
          ),
      ];
      blocks[blockIndex] = targetBlk.copyWith(exercises: reindexed);
      updatedDays.add(
        RoutineDay(
          id: day.id,
          routineId: day.routineId,
          dayNumber: day.dayNumber,
          dayName: day.dayName,
          notes: day.notes,
          blocks: blocks,
        ),
      );
    }

    final updatedRoutine = routine.copyWith(days: updatedDays);
    await DatabaseService.instance.saveRoutine(updatedRoutine);
    await _loadRoutines();
    widget.onDataChanged();
  }

  Future<Exercise?> _pickExerciseFromCatalog(List<Exercise> allExercises) async {
    String query = '';
    String selectedGroup = 'Todos';
    return showModalBottomSheet<Exercise>(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF131926),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheetState) {
          final filtered = allExercises.where((e) {
            final matchesGroup =
                selectedGroup == 'Todos' || e.muscleGroup == selectedGroup;
            final q = query.trim().toLowerCase();
            final matchesQuery = q.isEmpty ||
                e.name.toLowerCase().contains(q) ||
                e.muscleGroup.toLowerCase().contains(q) ||
                e.equipment.toLowerCase().contains(q);
            return matchesGroup && matchesQuery;
          }).toList();

          return DraggableScrollableSheet(
            expand: false,
            initialChildSize: 0.82,
            minChildSize: 0.5,
            maxChildSize: 0.95,
            builder: (ctx, scrollCtrl) => Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 14, 12, 8),
                  child: Row(
                    children: [
                      const Expanded(
                        child: Text(
                          'Elegir Ejercicio del Catálogo',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 17,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close_rounded,
                            color: Colors.white60),
                        onPressed: () => Navigator.pop(ctx),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: TextField(
                    autofocus: false,
                    onChanged: (v) => setSheetState(() => query = v),
                    decoration: InputDecoration(
                      hintText: 'Buscar ejercicio, músculo o equipo...',
                      prefixIcon: const Icon(Icons.search_rounded),
                      filled: true,
                      fillColor: const Color(0xFF0C111B),
                      isDense: true,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  height: 36,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    children: ExerciseCatalogSeed.muscleGroups.map((g) {
                      final sel = g == selectedGroup;
                      return Padding(
                        padding: const EdgeInsets.only(right: 6),
                        child: ChoiceChip(
                          visualDensity: VisualDensity.compact,
                          label: Text(g, style: const TextStyle(fontSize: 11.5)),
                          selected: sel,
                          onSelected: (_) =>
                              setSheetState(() => selectedGroup = g),
                        ),
                      );
                    }).toList(),
                  ),
                ),
                const SizedBox(height: 6),
                Expanded(
                  child: ListView.builder(
                    controller: scrollCtrl,
                    itemCount: filtered.length,
                    itemBuilder: (_, idx) {
                      final ex = filtered[idx];
                      return ListTile(
                        dense: true,
                        title: Text(
                          ex.name,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: 13.5,
                          ),
                        ),
                        subtitle: Text(
                          '${ex.muscleGroup} • ${ex.equipment}',
                          style: const TextStyle(
                              color: Colors.white60, fontSize: 11.5),
                        ),
                        trailing: const Icon(Icons.chevron_right_rounded,
                            color: Color(0xFFCCFF00)),
                        onTap: () => Navigator.pop(ctx, ex),
                      );
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Future<void> _showEditOrAddExerciseInBlockDialog({
    required Routine routine,
    required int dayIndex,
    required int blockIndex,
    int? exerciseIndex, // null = agregar nuevo ejercicio al bloque/circuito
  }) async {
    final day = routine.days[dayIndex];
    final blk = day.effectiveBlocks[blockIndex];
    final isEdit = exerciseIndex != null;
    final existing = isEdit ? blk.exercises[exerciseIndex] : null;
    final allExercises = await DatabaseService.instance.getAllExercises();
    if (!mounted) return;

    Exercise? selectedEx = existing?.exercise ??
        (existing != null
            ? allExercises.cast<Exercise?>().firstWhere(
                  (e) => e?.id == existing.exerciseId,
                  orElse: () => null,
                )
            : null);

    // Si está agregando uno nuevo, abrir primero el selector del catálogo
    if (!isEdit) {
      selectedEx = await _pickExerciseFromCatalog(allExercises);
      if (selectedEx == null || !mounted) return;
    }

    final setsCtrl = TextEditingController(
      text: (existing?.targetSets ?? (blk.isCircuit ? 1 : 3)).toString(),
    );
    final repsCtrl = TextEditingController(
      text: existing?.targetReps ??
          (blk.blockType == 'emom'
              ? 'Minuto ${blk.exercises.length + 1}'
              : (blk.isCircuit ? '15 reps' : '10-12')),
    );
    final notesCtrl = TextEditingController(text: existing?.notes ?? '');
    final color = blockTypeColor(blk.blockType);

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDlgState) => AlertDialog(
          backgroundColor: const Color(0xFF161D2B),
          title: Row(
            children: [
              Icon(
                isEdit ? Icons.edit_rounded : Icons.add_circle_outline_rounded,
                color: color,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  isEdit ? 'Modificar Ejercicio' : 'Agregar Ejercicio',
                  style: const TextStyle(
                      fontSize: 17, fontWeight: FontWeight.w800),
                ),
              ),
            ],
          ),
          content: SizedBox(
            width: 420,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${day.dayName}  •  ${blk.name}',
                    style: TextStyle(
                      color: color,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0C111B),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFF28344B)),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'EJERCICIO',
                                style: TextStyle(
                                  color: Colors.white54,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                selectedEx?.name ??
                                    'Ejercicio #${existing?.exerciseId ?? 0}',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 13.5,
                                ),
                              ),
                              if (selectedEx != null)
                                Text(
                                  '${selectedEx!.muscleGroup} • ${selectedEx!.equipment}',
                                  style: const TextStyle(
                                    color: Colors.white60,
                                    fontSize: 11.5,
                                  ),
                                ),
                            ],
                          ),
                        ),
                        TextButton.icon(
                          onPressed: () async {
                            final picked =
                                await _pickExerciseFromCatalog(allExercises);
                            if (picked != null) {
                              setDlgState(() => selectedEx = picked);
                            }
                          },
                          icon: const Icon(Icons.swap_horiz_rounded, size: 18),
                          label: const Text('Cambiar'),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  if (!blk.isCircuit) ...[
                    Row(
                      children: [
                        Expanded(
                          flex: 2,
                          child: TextField(
                            controller: setsCtrl,
                            keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                              labelText: 'Series',
                              filled: true,
                              fillColor: const Color(0xFF0C111B),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          flex: 3,
                          child: TextField(
                            controller: repsCtrl,
                            decoration: InputDecoration(
                              labelText: 'Repeticiones',
                              hintText: 'Ej: 8-12, al fallo',
                              filled: true,
                              fillColor: const Color(0xFF0C111B),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ] else ...[
                    TextField(
                      controller: repsCtrl,
                      decoration: InputDecoration(
                        labelText: 'Objetivo / Estación en el circuito',
                        hintText: 'Ej: Minuto 1, 20 reps, 30 seg, 20 metros',
                        filled: true,
                        fillColor: const Color(0xFF0C111B),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ],
                  const SizedBox(height: 10),
                  TextField(
                    controller: notesCtrl,
                    decoration: InputDecoration(
                      labelText: 'Notas (opcional)',
                      hintText: 'Ej: Pausa 2 seg abajo / carga sugerida',
                      filled: true,
                      fillColor: const Color(0xFF0C111B),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancelar'),
            ),
            FilledButton.icon(
              onPressed: selectedEx?.id == null
                  ? null
                  : () => Navigator.pop(ctx, true),
              icon: const Icon(Icons.check_rounded, size: 18),
              label: Text(isEdit ? 'Guardar' : 'Agregar'),
            ),
          ],
        ),
      ),
    );

    if (confirmed == true && selectedEx?.id != null) {
      final newItem = RoutineExerciseItem(
        exerciseId: selectedEx!.id!,
        orderIndex: isEdit ? exerciseIndex : blk.exercises.length,
        targetSets: blk.isCircuit
            ? 1
            : (int.tryParse(setsCtrl.text.trim()) ?? 3).clamp(1, 30),
        targetReps: repsCtrl.text.trim().isEmpty ? '10' : repsCtrl.text.trim(),
        notes: notesCtrl.text.trim(),
        exercise: selectedEx,
      );
      final updatedList = List<RoutineExerciseItem>.from(blk.exercises);
      if (isEdit) {
        updatedList[exerciseIndex] = newItem;
      } else {
        updatedList.add(newItem);
      }
      await _updateRoutineBlockExercises(
        routine: routine,
        dayIndex: dayIndex,
        blockIndex: blockIndex,
        updatedExercises: updatedList,
      );
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              isEdit
                  ? 'Ejercicio actualizado en "${blk.name}".'
                  : '"${selectedEx!.name}" agregado a "${blk.name}".',
            ),
          ),
        );
      }
    }

    setsCtrl.dispose();
    repsCtrl.dispose();
    notesCtrl.dispose();
  }

  Future<void> _confirmDeleteExerciseFromBlock({
    required Routine routine,
    required int dayIndex,
    required int blockIndex,
    required int exerciseIndex,
  }) async {
    final day = routine.days[dayIndex];
    final blk = day.effectiveBlocks[blockIndex];
    final item = blk.exercises[exerciseIndex];
    final exName = item.exercise?.name ?? 'Ejercicio #${item.exerciseId}';

    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF161D2B),
        title: const Text('Eliminar Ejercicio'),
        content: Text(
          '¿Quitar "$exName" de "${blk.name}" (${day.dayName})?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.redAccent),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );

    if (confirm == true) {
      final updatedList = List<RoutineExerciseItem>.from(blk.exercises)
        ..removeAt(exerciseIndex);
      await _updateRoutineBlockExercises(
        routine: routine,
        dayIndex: dayIndex,
        blockIndex: blockIndex,
        updatedExercises: updatedList,
      );
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('"$exName" eliminado de "${blk.name}".'),
          ),
        );
      }
    }
  }

  Future<void> _showShareRoutineModal(Routine routine) async {
    final shareText = await RoutineShareService.exportRoutineToShareText(routine);
    if (!mounted) return;

    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF131926),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: const Color(0xFFCCFF00).withOpacity(0.16),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(
                      Icons.share_rounded,
                      color: Color(0xFFCCFF00),
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Compartir Rutina',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        Text(
                          routine.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Color(0xFFCCFF00),
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close_rounded, color: Colors.white60),
                    onPressed: () => Navigator.pop(ctx),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              const Text(
                'Envía este texto por WhatsApp, Telegram o mensaje. En el otro teléfono solo deben ir a Rutinas → Importar y pegar el mensaje completo (funciona 100% sin servidor).',
                style: TextStyle(color: Colors.white70, fontSize: 13, height: 1.35),
              ),
              const SizedBox(height: 12),
              Container(
                width: double.infinity,
                constraints: const BoxConstraints(maxHeight: 200),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFF0A0E16),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: const Color(0xFF28344B)),
                ),
                child: SingleChildScrollView(
                  child: SelectableText(
                    shareText,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 12,
                      fontFamily: 'monospace',
                      height: 1.35,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 13),
                        side: const BorderSide(color: Color(0xFF00E5FF)),
                        foregroundColor: const Color(0xFF00E5FF),
                      ),
                      onPressed: () async {
                        await Clipboard.setData(ClipboardData(text: shareText));
                        if (ctx.mounted) Navigator.pop(ctx);
                        if (mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                '¡Texto de rutina copiado! Pégalo en WhatsApp o cualquier app.',
                              ),
                            ),
                          );
                        }
                      },
                      icon: const Icon(Icons.copy_rounded, size: 18),
                      label: const Text('Copiar Texto'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: FilledButton.icon(
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 13),
                      ),
                      onPressed: () async {
                        final openedNative = await CircuitSoundService.instance
                            .sharePlainText(
                          shareText,
                          subject: 'Rutina IronPulse: ${routine.name}',
                        );
                        if (!openedNative) {
                          await Clipboard.setData(
                              ClipboardData(text: shareText));
                          if (ctx.mounted) Navigator.pop(ctx);
                          if (mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'Texto copiado al portapapeles listo para enviar.',
                                ),
                              ),
                            );
                          }
                        } else if (ctx.mounted) {
                          Navigator.pop(ctx);
                        }
                      },
                      icon: const Icon(Icons.send_rounded, size: 18),
                      label: const Text('Enviar / WhatsApp'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _showImportRoutineDialog() async {
    final textCtrl = TextEditingController();
    ParsedSharedRoutine? parsedPreview;
    String? errorMessage;
    bool setActive = true;
    bool importing = false;

    void tryParse(String raw, StateSetter setDlgState) {
      if (raw.trim().isEmpty) {
        setDlgState(() {
          parsedPreview = null;
          errorMessage = null;
        });
        return;
      }
      try {
        final parsed = RoutineShareService.parseSharedRoutine(raw);
        setDlgState(() {
          parsedPreview = parsed;
          errorMessage = null;
        });
      } on FormatException catch (e) {
        setDlgState(() {
          parsedPreview = null;
          errorMessage = e.message;
        });
      } catch (_) {
        setDlgState(() {
          parsedPreview = null;
          errorMessage = 'No se pudo interpretar el texto pegado.';
        });
      }
    }

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDlgState) => AlertDialog(
          backgroundColor: const Color(0xFF161D2B),
          title: const Row(
            children: [
              Icon(Icons.file_download_rounded, color: Color(0xFFCCFF00)),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Importar Rutina',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                ),
              ),
            ],
          ),
          content: SizedBox(
            width: 440,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Pega el mensaje completo o el código compartido por otro teléfono para agregarlo a ${widget.username}.',
                    style: const TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: const Color(0xFF00E5FF),
                        side: const BorderSide(color: Color(0xFF00E5FF)),
                      ),
                      onPressed: () async {
                        final clip =
                            await Clipboard.getData(Clipboard.kTextPlain);
                        final pasted = clip?.text ?? '';
                        textCtrl.text = pasted;
                        tryParse(pasted, setDlgState);
                      },
                      icon: const Icon(Icons.content_paste_rounded, size: 18),
                      label: const Text('Pegar desde el portapapeles'),
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: textCtrl,
                    minLines: 4,
                    maxLines: 7,
                    onChanged: (val) => tryParse(val, setDlgState),
                    style: const TextStyle(fontSize: 12.5, fontFamily: 'monospace'),
                    decoration: InputDecoration(
                      hintText:
                          'Pega aquí el mensaje de WhatsApp o el código IRONPULSE_RUTINA_V1:...',
                      filled: true,
                      fillColor: const Color(0xFF0C111B),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  if (errorMessage != null) ...[
                    const SizedBox(height: 10),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.redAccent.withOpacity(0.14),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                            color: Colors.redAccent.withOpacity(0.55)),
                      ),
                      child: Text(
                        errorMessage!,
                        style: const TextStyle(
                          color: Colors.redAccent,
                          fontSize: 12.5,
                        ),
                      ),
                    ),
                  ],
                  if (parsedPreview != null) ...[
                    const SizedBox(height: 12),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFFCCFF00).withOpacity(0.10),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: const Color(0xFFCCFF00).withOpacity(0.65),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.verified_rounded,
                                  color: Color(0xFFCCFF00), size: 18),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Text(
                                  parsedPreview!.name,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w800,
                                    fontSize: 14.5,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${parsedPreview!.days.length} días • ${parsedPreview!.totalBlocks} bloques • ${parsedPreview!.totalExercises} ejercicios',
                            style: const TextStyle(
                              color: Color(0xFFCCFF00),
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 6,
                            runSpacing: 6,
                            children: parsedPreview!.days
                                .map(
                                  (d) => Chip(
                                    visualDensity: VisualDensity.compact,
                                    label: Text(
                                      d.dayName,
                                      style: const TextStyle(fontSize: 11),
                                    ),
                                  ),
                                )
                                .toList(),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 6),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      dense: true,
                      activeColor: const Color(0xFFCCFF00),
                      title: const Text(
                        'Activar esta rutina inmediatamente',
                        style: TextStyle(fontSize: 13),
                      ),
                      value: setActive,
                      onChanged: (v) => setDlgState(() => setActive = v),
                    ),
                  ],
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: importing ? null : () => Navigator.pop(ctx),
              child: const Text('Cancelar'),
            ),
            FilledButton.icon(
              onPressed: (parsedPreview == null || importing)
                  ? null
                  : () async {
                      setDlgState(() => importing = true);
                      final saved =
                          await RoutineShareService.importSharedRoutine(
                        parsedPreview!,
                        setActive: setActive,
                      );
                      await _loadRoutines();
                      widget.onDataChanged();
                      if (ctx.mounted) Navigator.pop(ctx);
                      if (mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              '¡Rutina "${saved.name}" importada correctamente!',
                            ),
                          ),
                        );
                      }
                    },
              icon: importing
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.download_done_rounded, size: 18),
              label: const Text('Importar Rutina'),
            ),
          ],
        ),
      ),
    );
    textCtrl.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isCompact = MediaQuery.of(context).size.width < 520;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Rutinas de ${widget.username}',
          overflow: TextOverflow.ellipsis,
        ),
        actions: [
          if (isCompact) ...[
            IconButton(
              tooltip: 'Importar Rutina compartida',
              onPressed: _showImportRoutineDialog,
              icon: const Icon(Icons.file_download_outlined,
                  color: Color(0xFF00E5FF)),
            ),
            IconButton(
              tooltip: 'Plantillas Prearmadas',
              onPressed: _showPresetTemplatesModal,
              icon: const Icon(Icons.auto_awesome_rounded,
                  color: Color(0xFFCCFF00)),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: FilledButton.icon(
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                ),
                onPressed: () => _openRoutineEditor(),
                icon: const Icon(Icons.add, size: 18),
                label: const Text('Nueva'),
              ),
            ),
          ] else ...[
            OutlinedButton.icon(
              onPressed: _showImportRoutineDialog,
              icon: const Icon(Icons.file_download_outlined, size: 17),
              label: const Text('Importar'),
            ),
            const SizedBox(width: 8),
            OutlinedButton.icon(
              onPressed: _showPresetTemplatesModal,
              icon: const Icon(Icons.auto_awesome_rounded, size: 17),
              label: const Text('Plantillas'),
            ),
            const SizedBox(width: 8),
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: FilledButton.icon(
                onPressed: () => _openRoutineEditor(),
                icon: const Icon(Icons.add),
                label: const Text('Nueva Rutina'),
              ),
            ),
          ],
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _routines.isEmpty
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(28),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.calendar_month_rounded,
                          size: 68,
                          color: Color(0xFFCCFF00),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          '¡Armemos tu plan semanal, ${widget.username}!',
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 21,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Crea una rutina combinando bloques de musculación y circuitos (EMOM, AMRAP, Rondas o HIIT), o importa en 1 clic la Rutina Híbrida de 5 días.',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.white70, height: 1.4),
                        ),
                        const SizedBox(height: 22),
                        Wrap(
                          spacing: 12,
                          runSpacing: 12,
                          alignment: WrapAlignment.center,
                          children: [
                            FilledButton.icon(
                              onPressed: () => _openRoutineEditor(),
                              icon: const Icon(Icons.add_circle_outline),
                              label: const Text('Crear Rutina Personalizada'),
                            ),
                            OutlinedButton.icon(
                              onPressed: _showPresetTemplatesModal,
                              icon: const Icon(Icons.auto_awesome),
                              label: const Text('Importar Plantilla Prearmada'),
                            ),
                            OutlinedButton.icon(
                              onPressed: _showImportRoutineDialog,
                              icon: const Icon(Icons.file_download_outlined),
                              label: const Text('Importar desde Texto / WhatsApp'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: _routines.length,
                  itemBuilder: (ctx, i) {
                    final routine = _routines[i];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                        side: BorderSide(
                          color: routine.isActive
                              ? const Color(0xFFCCFF00)
                              : const Color(0xFF28344B),
                          width: routine.isActive ? 1.8 : 1.0,
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                if (routine.isActive)
                                  Container(
                                    margin: const EdgeInsets.only(right: 10),
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFCCFF00),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: const Text(
                                      'RUTINA ACTIVA',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontWeight: FontWeight.w900,
                                        fontSize: 11,
                                      ),
                                    ),
                                  ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF00E5FF)
                                        .withOpacity(0.15),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Text(
                                    '${routine.days.length} Días / Semana',
                                    style: const TextStyle(
                                      color: Color(0xFF00E5FF),
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                                const Spacer(),
                                if (!routine.isActive && routine.id != null)
                                  TextButton.icon(
                                    onPressed: () async {
                                      await DatabaseService.instance
                                          .setActiveRoutine(routine.id!);
                                      await _loadRoutines();
                                      widget.onDataChanged();
                                    },
                                    icon: const Icon(
                                        Icons.check_circle_outline,
                                        size: 18),
                                    label: const Text('Activar'),
                                  ),
                                IconButton(
                                  tooltip: 'Compartir Rutina con otro teléfono',
                                  icon: const Icon(
                                    Icons.share_rounded,
                                    color: Color(0xFFCCFF00),
                                  ),
                                  onPressed: () =>
                                      _showShareRoutineModal(routine),
                                ),
                                IconButton(
                                  tooltip: 'Asignar / Copiar a otro Alumno',
                                  icon: const Icon(
                                      Icons.group_add_outlined,
                                      color: Color(0xFF00E5FF)),
                                  onPressed: () =>
                                      _showCopyRoutineToStudentDialog(routine),
                                ),
                                IconButton(
                                  tooltip: 'Modificar Rutina',
                                  icon: const Icon(Icons.edit_outlined,
                                      color: Colors.white70),
                                  onPressed: () => _openRoutineEditor(
                                      existingRoutine: routine),
                                ),
                                IconButton(
                                  tooltip: 'Eliminar Rutina',
                                  icon: const Icon(Icons.delete_outline,
                                      color: Colors.redAccent),
                                  onPressed: () =>
                                      _confirmDeleteRoutine(routine),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text(
                              routine.name,
                              style: const TextStyle(
                                fontSize: 19,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                              ),
                            ),
                            if (routine.description.isNotEmpty) ...[
                              const SizedBox(height: 4),
                              Text(
                                routine.description,
                                style: const TextStyle(
                                  color: Colors.white60,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                            const Divider(height: 24),
                            // Listado de días de la rutina semanal con sus Bloques y Circuitos
                            ...routine.days.asMap().entries.map((dayEntry) {
                              final dayIdx = dayEntry.key;
                              final day = dayEntry.value;
                              final blocks = day.effectiveBlocks;
                              return Container(
                                margin: const EdgeInsets.only(bottom: 12),
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF111622),
                                  borderRadius: BorderRadius.circular(14),
                                  border: Border.all(
                                      color: const Color(0xFF232E42)),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Text(
                                            day.dayName,
                                            style: const TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 15,
                                              color: Color(0xFFCCFF00),
                                            ),
                                          ),
                                        ),
                                        FilledButton.tonalIcon(
                                          onPressed: () async {
                                            final logged =
                                                await Navigator.push<bool>(
                                              context,
                                              MaterialPageRoute(
                                                builder: (_) =>
                                                    WorkoutSessionScreen(
                                                  username: widget.username,
                                                  weightUnit: widget.weightUnit,
                                                  routine: routine,
                                                  routineDay: day,
                                                ),
                                              ),
                                            );
                                            if (logged == true) {
                                              widget.onDataChanged();
                                            }
                                          },
                                          icon: const Icon(
                                              Icons.play_arrow_rounded,
                                              size: 18),
                                          label: const Text('Entrenar Día'),
                                        ),
                                      ],
                                    ),
                                    if (day.notes.isNotEmpty) ...[
                                      const SizedBox(height: 6),
                                      Text(
                                        'Nota: ${day.notes}',
                                        style: const TextStyle(
                                          color: Colors.white60,
                                          fontStyle: FontStyle.italic,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ],
                                    const SizedBox(height: 8),
                                    if (blocks.isEmpty)
                                      const Text(
                                        'Sin bloques ni circuitos asignados aún.',
                                        style: TextStyle(
                                            color: Colors.white54,
                                            fontSize: 12.5),
                                      )
                                    else
                                      ...blocks.asMap().entries.map((blkEntry) {
                                        final blkIdx = blkEntry.key;
                                        final blk = blkEntry.value;
                                        final color =
                                            blockTypeColor(blk.blockType);
                                        return Container(
                                          margin:
                                              const EdgeInsets.only(bottom: 8),
                                          padding: const EdgeInsets.all(10),
                                          decoration: BoxDecoration(
                                            color: const Color(0xFF161E2F),
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            border: Border.all(
                                              color: color.withOpacity(0.35),
                                            ),
                                          ),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                children: [
                                                  Icon(
                                                    blockTypeIcon(
                                                        blk.blockType),
                                                    size: 15,
                                                    color: color,
                                                  ),
                                                  const SizedBox(width: 6),
                                                  Expanded(
                                                    child: Text(
                                                      blk.name,
                                                      style: TextStyle(
                                                        color: color,
                                                        fontWeight:
                                                            FontWeight.w800,
                                                        fontSize: 13,
                                                      ),
                                                    ),
                                                  ),
                                                  Container(
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                      horizontal: 8,
                                                      vertical: 2,
                                                    ),
                                                    decoration: BoxDecoration(
                                                      color: color
                                                          .withOpacity(0.16),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8),
                                                    ),
                                                    child: Text(
                                                      blk.typeBadgeLabel,
                                                      style: TextStyle(
                                                        color: color,
                                                        fontSize: 10.5,
                                                        fontWeight:
                                                            FontWeight.w800,
                                                      ),
                                                    ),
                                                  ),
                                                  const SizedBox(width: 4),
                                                  InkWell(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8),
                                                    onTap: () =>
                                                        _showEditOrAddExerciseInBlockDialog(
                                                      routine: routine,
                                                      dayIndex: dayIdx,
                                                      blockIndex: blkIdx,
                                                    ),
                                                    child: Tooltip(
                                                      message:
                                                          'Agregar ejercicio a ${blk.name}',
                                                      child: Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .all(4),
                                                        child: Icon(
                                                          Icons
                                                              .add_circle_outline_rounded,
                                                          size: 18,
                                                          color: color,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              if (blk.notes.isNotEmpty) ...[
                                                const SizedBox(height: 4),
                                                Text(
                                                  blk.notes,
                                                  style: const TextStyle(
                                                    color: Colors.white54,
                                                    fontSize: 11.5,
                                                  ),
                                                ),
                                              ],
                                              const SizedBox(height: 6),
                                              if (blk.exercises.isEmpty)
                                                const Text(
                                                  'Sin ejercicios. Toca "+" para agregar.',
                                                  style: TextStyle(
                                                    color: Colors.white38,
                                                    fontSize: 11.5,
                                                    fontStyle: FontStyle.italic,
                                                  ),
                                                )
                                              else
                                                ...blk.exercises
                                                    .asMap()
                                                    .entries
                                                    .map((exEntry) {
                                                  final exIdx = exEntry.key;
                                                  final item = exEntry.value;
                                                  final exName =
                                                      item.exercise?.name ??
                                                          'Ejercicio #${item.exerciseId}';
                                                  final eq =
                                                      item.exercise?.equipment ??
                                                          '';
                                                  final targetLabel =
                                                      blk.isCircuit
                                                          ? item.targetReps
                                                          : '${item.targetSets} × ${item.targetReps}';
                                                  return Padding(
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                        vertical: 2.5),
                                                    child: Row(
                                                      children: [
                                                        Icon(
                                                          blk.isCircuit
                                                              ? Icons
                                                                  .radio_button_checked_rounded
                                                              : Icons
                                                                  .bolt_rounded,
                                                          size: 13,
                                                          color: color,
                                                        ),
                                                        const SizedBox(
                                                            width: 6),
                                                        Expanded(
                                                          child: Text(
                                                            '$exName${eq.isNotEmpty ? " ($eq)" : ""}',
                                                            style:
                                                                const TextStyle(
                                                              color:
                                                                  Colors.white,
                                                              fontSize: 12.5,
                                                            ),
                                                          ),
                                                        ),
                                                        Container(
                                                          padding:
                                                              const EdgeInsets
                                                                  .symmetric(
                                                            horizontal: 7,
                                                            vertical: 2,
                                                          ),
                                                          decoration:
                                                              BoxDecoration(
                                                            color:
                                                                Colors.white10,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        8),
                                                          ),
                                                          child: Text(
                                                            targetLabel,
                                                            style: TextStyle(
                                                              color: color,
                                                              fontSize: 11,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w700,
                                                            ),
                                                          ),
                                                        ),
                                                        const SizedBox(
                                                            width: 4),
                                                        InkWell(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(8),
                                                          onTap: () =>
                                                              _showEditOrAddExerciseInBlockDialog(
                                                            routine: routine,
                                                            dayIndex: dayIdx,
                                                            blockIndex: blkIdx,
                                                            exerciseIndex:
                                                                exIdx,
                                                          ),
                                                          child: const Tooltip(
                                                            message:
                                                                'Modificar ejercicio',
                                                            child: Padding(
                                                              padding:
                                                                  EdgeInsets
                                                                      .all(4),
                                                              child: Icon(
                                                                Icons
                                                                    .edit_outlined,
                                                                size: 16,
                                                                color: Colors
                                                                    .white70,
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                        InkWell(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(8),
                                                          onTap: () =>
                                                              _confirmDeleteExerciseFromBlock(
                                                            routine: routine,
                                                            dayIndex: dayIdx,
                                                            blockIndex: blkIdx,
                                                            exerciseIndex:
                                                                exIdx,
                                                          ),
                                                          child: const Tooltip(
                                                            message:
                                                                'Eliminar ejercicio',
                                                            child: Padding(
                                                              padding:
                                                                  EdgeInsets
                                                                      .all(4),
                                                              child: Icon(
                                                                Icons
                                                                    .delete_outline_rounded,
                                                                size: 16,
                                                                color: Colors
                                                                    .redAccent,
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  );
                                                }),
                                            ],
                                          ),
                                        );
                                      }),
                                  ],
                                ),
                              );
                            }),
                          ],
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}

// =============================================================================
// EDITOR DE RUTINAS SEMANALES CON BLOQUES DE MUSCULACIÓN Y CIRCUITOS
// =============================================================================
class RoutineEditorScreen extends StatefulWidget {
  final Routine? existingRoutine;

  const RoutineEditorScreen({super.key, this.existingRoutine});

  @override
  State<RoutineEditorScreen> createState() => _RoutineEditorScreenState();
}

class _RoutineEditorScreenState extends State<RoutineEditorScreen> {
  late TextEditingController _nameCtrl;
  late TextEditingController _descCtrl;
  late int _daysPerWeek;
  late List<_EditableRoutineDay> _editableDays;
  bool _isActive = true;

  @override
  void initState() {
    super.initState();
    final r = widget.existingRoutine;
    _nameCtrl = TextEditingController(
      text: r?.name ?? 'Mi Rutina Híbrida / Musculación',
    );
    _descCtrl = TextEditingController(
      text: r?.description ??
          'Combina bloques de fuerza/musculación y circuitos metabólicos',
    );
    _isActive = r?.isActive ?? true;
    _daysPerWeek = r != null && r.days.isNotEmpty ? r.days.length : 4;

    if (r != null && r.days.isNotEmpty) {
      _editableDays = r.days.map((d) {
        final effBlocks = d.effectiveBlocks;
        return _EditableRoutineDay(
          nameCtrl: TextEditingController(text: d.dayName),
          notesCtrl: TextEditingController(text: d.notes),
          blocks: effBlocks
              .map(
                (b) => _EditableRoutineBlock(
                  name: b.name,
                  blockType: b.blockType,
                  durationMinutes: b.durationMinutes,
                  rounds: b.rounds,
                  workSeconds: b.workSeconds,
                  restSeconds: b.restSeconds,
                  notes: b.notes,
                  exercises: List<RoutineExerciseItem>.from(b.exercises),
                ),
              )
              .toList(),
        );
      }).toList();
    } else {
      _editableDays = List.generate(
        _daysPerWeek,
        (i) => _EditableRoutineDay(
          nameCtrl: TextEditingController(text: 'Día ${i + 1}: Entrenamiento'),
          notesCtrl: TextEditingController(),
          blocks: [
            _EditableRoutineBlock(
              name: 'Bloque A (Fuerza)',
              blockType: 'strength',
              exercises: [],
            ),
          ],
        ),
      );
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _descCtrl.dispose();
    for (final d in _editableDays) {
      d.nameCtrl.dispose();
      d.notesCtrl.dispose();
    }
    super.dispose();
  }

  void _updateDaysCount(int newCount) {
    setState(() {
      _daysPerWeek = newCount;
      while (_editableDays.length < newCount) {
        final idx = _editableDays.length + 1;
        _editableDays.add(
          _EditableRoutineDay(
            nameCtrl: TextEditingController(text: 'Día $idx: Entrenamiento'),
            notesCtrl: TextEditingController(),
            blocks: [
              _EditableRoutineBlock(
                name: 'Bloque A (Fuerza)',
                blockType: 'strength',
                exercises: [],
              ),
            ],
          ),
        );
      }
      if (_editableDays.length > newCount) {
        _editableDays = _editableDays.sublist(0, newCount);
      }
    });
  }

  String _nextBlockLetter(int count) {
    const letters = ['A', 'B', 'C', 'D', 'E', 'F', 'G', 'H'];
    if (count < letters.length) return letters[count];
    return '${count + 1}';
  }

  Future<void> _showCreateOrEditBlockDialog(
    int dayIdx, {
    int? blockIdx,
    String initialType = 'strength',
  }) async {
    final isEditing = blockIdx != null;
    final existing =
        isEditing ? _editableDays[dayIdx].blocks[blockIdx] : null;

    String blockType = existing?.blockType ?? initialType;
    final letter = _nextBlockLetter(_editableDays[dayIdx].blocks.length);

    String defaultNameForType(String t) {
      switch (t) {
        case 'emom':
          return 'Bloque $letter (Circuito EMOM)';
        case 'amrap':
          return 'Bloque $letter (Circuito AMRAP)';
        case 'rounds':
          return 'Bloque $letter (Circuito por Rondas)';
        case 'hiit':
          return 'Bloque $letter (HIIT Intervalos)';
        case 'strength':
        default:
          return 'Bloque $letter (Fuerza / Musculación)';
      }
    }

    final nameCtrl = TextEditingController(
      text: existing?.name ?? defaultNameForType(blockType),
    );
    final durationCtrl = TextEditingController(
      text: (existing?.durationMinutes ??
              (blockType == 'emom' ? 20 : 15))
          .toString(),
    );
    final roundsCtrl = TextEditingController(
      text: (existing?.rounds ??
              (blockType == 'hiit' ? 20 : (blockType == 'rounds' ? 6 : 4)))
          .toString(),
    );
    final workCtrl = TextEditingController(
      text: (existing?.workSeconds ?? 30).toString(),
    );
    final restCtrl = TextEditingController(
      text: (existing?.restSeconds ?? 30).toString(),
    );
    final notesCtrl = TextEditingController(text: existing?.notes ?? '');

    final result = await showDialog<_EditableRoutineBlock>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          backgroundColor: const Color(0xFF161D2B),
          title: Text(
            isEditing
                ? 'Configurar Bloque / Circuito'
                : (blockType == 'strength'
                    ? 'Nuevo Bloque de Musculación'
                    : 'Nuevo Circuito de Ejercicios'),
          ),
          content: SizedBox(
            width: 460,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Tipo de Bloque:',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                      color: Colors.white70,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final opt in const [
                        ('strength', 'Musculación'),
                        ('emom', 'EMOM'),
                        ('amrap', 'AMRAP'),
                        ('rounds', 'Por Rondas'),
                        ('hiit', 'HIIT'),
                      ])
                        ChoiceChip(
                          label: Text(opt.$2),
                          selected: blockType == opt.$1,
                          selectedColor:
                              blockTypeColor(opt.$1).withOpacity(0.28),
                          onSelected: (_) {
                            setDialogState(() {
                              final prevDefault = defaultNameForType(blockType);
                              blockType = opt.$1;
                              if (!isEditing &&
                                  (nameCtrl.text.trim().isEmpty ||
                                      nameCtrl.text == prevDefault)) {
                                nameCtrl.text = defaultNameForType(blockType);
                              }
                            });
                          },
                        ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: nameCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Nombre del Bloque o Circuito',
                      hintText: 'Ej: Bloque A (Fuerza) o Bloque C (EMOM 20\')',
                    ),
                  ),
                  const SizedBox(height: 12),
                  if (blockType == 'emom') ...[
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: durationCtrl,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              labelText: 'Duración Total (min)',
                              hintText: 'Ej: 20 o 40',
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: TextField(
                            controller: roundsCtrl,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              labelText: 'Vueltas (opcional)',
                              hintText: 'Ej: 5 o 8',
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'EMOM: Realizas una estación cada minuto en punto hasta completar el tiempo total.',
                      style: TextStyle(color: Colors.white54, fontSize: 12),
                    ),
                  ] else if (blockType == 'amrap') ...[
                    TextField(
                      controller: durationCtrl,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Tiempo del AMRAP (minutos)',
                        hintText: 'Ej: 15',
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'AMRAP: Completa la mayor cantidad de rondas posibles antes de que el reloj llegue a 0.',
                      style: TextStyle(color: Colors.white54, fontSize: 12),
                    ),
                  ] else if (blockType == 'rounds') ...[
                    TextField(
                      controller: roundsCtrl,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Cantidad de Rondas',
                        hintText: 'Ej: 4 o 6',
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Por Rondas: Completa la secuencia de ejercicios la cantidad de vueltas indicada.',
                      style: TextStyle(color: Colors.white54, fontSize: 12),
                    ),
                  ] else if (blockType == 'hiit') ...[
                    TextField(
                      controller: roundsCtrl,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Cantidad de Rondas / Intervalos',
                        hintText: 'Ej: 20',
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: workCtrl,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              labelText: 'Trabajo (seg)',
                              hintText: 'Ej: 30',
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: TextField(
                            controller: restCtrl,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              labelText: 'Descanso (seg)',
                              hintText: 'Ej: 30',
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                  const SizedBox(height: 12),
                  TextField(
                    controller: notesCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Nota o indicación del bloque (Opcional)',
                      hintText: 'Ej: Ritmo constante Zona 2-3 o descanso 90s',
                    ),
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancelar'),
            ),
            FilledButton.icon(
              onPressed: () {
                final cleanName = nameCtrl.text.trim().isEmpty
                    ? defaultNameForType(blockType)
                    : nameCtrl.text.trim();
                Navigator.pop(
                  ctx,
                  _EditableRoutineBlock(
                    name: cleanName,
                    blockType: blockType,
                    durationMinutes: (blockType == 'emom' || blockType == 'amrap')
                        ? (int.tryParse(durationCtrl.text.trim()) ?? 15)
                            .clamp(1, 180)
                        : null,
                    rounds: (blockType == 'rounds' ||
                            blockType == 'hiit' ||
                            blockType == 'emom')
                        ? int.tryParse(roundsCtrl.text.trim())
                        : null,
                    workSeconds: blockType == 'hiit'
                        ? (int.tryParse(workCtrl.text.trim()) ?? 30)
                            .clamp(5, 600)
                        : null,
                    restSeconds: blockType == 'hiit'
                        ? (int.tryParse(restCtrl.text.trim()) ?? 30)
                            .clamp(0, 600)
                        : null,
                    notes: notesCtrl.text.trim(),
                    exercises: existing != null
                        ? List<RoutineExerciseItem>.from(existing.exercises)
                        : [],
                  ),
                );
              },
              icon: const Icon(Icons.check),
              label: Text(isEditing ? 'Guardar Bloque' : 'Agregar'),
            ),
          ],
        ),
      ),
    );

    if (result != null) {
      setState(() {
        if (isEditing) {
          _editableDays[dayIdx].blocks[blockIdx] = result;
        } else {
          _editableDays[dayIdx].blocks.add(result);
        }
      });
    }
  }

  Future<void> _addExerciseToBlock(int dayIndex, int blockIndex) async {
    final selectedExercise = await Navigator.push<Exercise>(
      context,
      MaterialPageRoute(
        builder: (_) => const ExercisesCatalogScreen(selectionMode: true),
      ),
    );

    if (selectedExercise == null || selectedExercise.id == null) return;

    final blk = _editableDays[dayIndex].blocks[blockIndex];
    final isCircuit = blk.isCircuit;

    final setsCtrl = TextEditingController(text: isCircuit ? '1' : '3');
    String defaultCircuitTarget() {
      if (blk.blockType == 'emom') {
        return 'Minuto ${blk.exercises.length + 1}';
      } else if (blk.blockType == 'hiit') {
        return '${blk.workSeconds ?? 30}" trabajo / ${blk.restSeconds ?? 30}" desc.';
      }
      return '15 reps';
    }

    final repsCtrl = TextEditingController(
      text: isCircuit ? defaultCircuitTarget() : '8-12',
    );
    final notesCtrl = TextEditingController();

    final configured = await showDialog<RoutineExerciseItem>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF161D2B),
        title: Text(selectedExercise.name),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Modalidad: ${selectedExercise.equipment} • ${selectedExercise.muscleGroup}',
              style: const TextStyle(color: Color(0xFFCCFF00), fontSize: 13),
            ),
            const SizedBox(height: 16),
            if (!isCircuit) ...[
              TextField(
                controller: setsCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Cantidad de Series',
                  hintText: 'Ej: 3 o 4',
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: repsCtrl,
                decoration: const InputDecoration(
                  labelText: 'Repeticiones por Serie',
                  hintText: 'Ej: 6-8, 10, 15, al fallo',
                ),
              ),
            ] else ...[
              TextField(
                controller: repsCtrl,
                decoration: const InputDecoration(
                  labelText: 'Objetivo en el Circuito / Estación',
                  hintText: 'Ej: Minuto 1, 20 reps, 20 Calorías, 20 metros, 30 seg',
                ),
              ),
            ],
            const SizedBox(height: 12),
            TextField(
              controller: notesCtrl,
              decoration: const InputDecoration(
                labelText: 'Nota opcional',
                hintText: 'Ej: Con pesa rusa pesada / alternar con barra',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () {
              final sets =
                  isCircuit ? 1 : (int.tryParse(setsCtrl.text.trim()) ?? 3);
              final reps =
                  repsCtrl.text.trim().isEmpty ? '10' : repsCtrl.text.trim();
              Navigator.pop(
                ctx,
                RoutineExerciseItem(
                  exerciseId: selectedExercise.id!,
                  orderIndex: blk.exercises.length,
                  targetSets: sets.clamp(1, 20),
                  targetReps: reps,
                  notes: notesCtrl.text.trim(),
                  exercise: selectedExercise,
                ),
              );
            },
            child: const Text('Agregar al Bloque'),
          ),
        ],
      ),
    );

    if (configured != null) {
      setState(() {
        _editableDays[dayIndex].blocks[blockIndex].exercises.add(configured);
      });
    }
  }

  Future<void> _editExerciseInBlockDialog(
      int dayIndex, int blockIndex, int exIndex) async {
    final blk = _editableDays[dayIndex].blocks[blockIndex];
    final item = blk.exercises[exIndex];
    final isCircuit = blk.isCircuit;

    final setsCtrl = TextEditingController(text: item.targetSets.toString());
    final repsCtrl = TextEditingController(text: item.targetReps);
    final notesCtrl = TextEditingController(text: item.notes);

    final updated = await showDialog<RoutineExerciseItem>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF161D2B),
        title: Text(item.exercise?.name ?? 'Editar Ejercicio'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (!isCircuit) ...[
              TextField(
                controller: setsCtrl,
                keyboardType: TextInputType.number,
                decoration:
                    const InputDecoration(labelText: 'Cantidad de Series'),
              ),
              const SizedBox(height: 12),
            ],
            TextField(
              controller: repsCtrl,
              decoration: InputDecoration(
                labelText: isCircuit
                    ? 'Objetivo en Circuito (Minuto / Reps / Metros / Cal)'
                    : 'Repeticiones',
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: notesCtrl,
              decoration: const InputDecoration(labelText: 'Nota (Opcional)'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () {
              final sets = isCircuit
                  ? 1
                  : (int.tryParse(setsCtrl.text.trim()) ?? item.targetSets);
              final reps = repsCtrl.text.trim().isEmpty
                  ? item.targetReps
                  : repsCtrl.text.trim();
              Navigator.pop(
                ctx,
                item.copyWith(
                  targetSets: sets.clamp(1, 20),
                  targetReps: reps,
                  notes: notesCtrl.text.trim(),
                ),
              );
            },
            child: const Text('Actualizar'),
          ),
        ],
      ),
    );

    if (updated != null) {
      setState(() {
        _editableDays[dayIndex].blocks[blockIndex].exercises[exIndex] = updated;
      });
    }
  }

  Future<void> _saveRoutine() async {
    if (_nameCtrl.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('Por favor ingresa un nombre para la rutina.')),
      );
      return;
    }

    final days = <RoutineDay>[];
    for (int i = 0; i < _editableDays.length; i++) {
      final ed = _editableDays[i];
      final blocks = <RoutineBlock>[];
      for (int bIdx = 0; bIdx < ed.blocks.length; bIdx++) {
        final eb = ed.blocks[bIdx];
        blocks.add(
          RoutineBlock(
            orderIndex: bIdx,
            name: eb.name,
            blockType: eb.blockType,
            durationMinutes: eb.durationMinutes,
            rounds: eb.rounds,
            workSeconds: eb.workSeconds,
            restSeconds: eb.restSeconds,
            notes: eb.notes,
            exercises: eb.exercises,
          ),
        );
      }

      days.add(
        RoutineDay(
          dayNumber: i + 1,
          dayName: ed.nameCtrl.text.trim().isEmpty
              ? 'Día ${i + 1}'
              : ed.nameCtrl.text.trim(),
          notes: ed.notesCtrl.text.trim(),
          blocks: blocks,
          exercises: blocks.expand((b) => b.exercises).toList(),
        ),
      );
    }

    final routine = Routine(
      id: widget.existingRoutine?.id,
      userId: widget.existingRoutine?.userId,
      name: _nameCtrl.text.trim(),
      daysPerWeek: days.length,
      description: _descCtrl.text.trim(),
      isActive: _isActive,
      createdAt:
          widget.existingRoutine?.createdAt ?? DateTime.now().toIso8601String(),
      days: days,
    );

    await DatabaseService.instance.saveRoutine(routine);
    if (mounted) {
      Navigator.pop(context, true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.existingRoutine != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(
            isEditing ? 'Modificar Rutina Semanal' : 'Crear Rutina Semanal'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: FilledButton.icon(
              onPressed: _saveRoutine,
              icon: const Icon(Icons.save_rounded),
              label: const Text('Guardar Rutina'),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Configuración General de la Rutina',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFCCFF00),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _nameCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Nombre de la Rutina',
                      hintText: 'Ej: Rutina Híbrida Fuerza + Circuitos',
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _descCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Descripción u Objetivo (Opcional)',
                      hintText:
                          'Ej: Bloques de fuerza + EMOM, AMRAP y HIIT final',
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Cantidad de Días de Entrenamiento por Semana:',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: List.generate(7, (idx) {
                      final d = idx + 1;
                      final selected = _daysPerWeek == d;
                      return ChoiceChip(
                        label: Text('$d ${d == 1 ? "Día" : "Días"}'),
                        selected: selected,
                        onSelected: (_) => _updateDaysCount(d),
                      );
                    }),
                  ),
                  const SizedBox(height: 8),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Establecer como mi rutina activa'),
                    value: _isActive,
                    activeColor: const Color(0xFFCCFF00),
                    onChanged: (v) => setState(() => _isActive = v),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Tarjetas de configuración de cada día de la semana (Bloques + Circuitos)
          ...List.generate(_editableDays.length, (dayIdx) {
            final edDay = _editableDays[dayIdx];
            return Card(
              margin: const EdgeInsets.only(bottom: 18),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 16,
                          backgroundColor: const Color(0xFFCCFF00),
                          foregroundColor: Colors.black,
                          child: Text(
                            '${dayIdx + 1}',
                            style: const TextStyle(fontWeight: FontWeight.w900),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: TextField(
                            controller: edDay.nameCtrl,
                            decoration: InputDecoration(
                              labelText: 'Nombre del Día ${dayIdx + 1}',
                              hintText:
                                  'Ej: Día ${dayIdx + 1}: Tracción y Potencia Cardíaca',
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: edDay.notesCtrl,
                      decoration: const InputDecoration(
                        isDense: true,
                        labelText: 'Nota del día (Opcional)',
                        hintText:
                            'Ej: Ritmo constante (Zona 2-3 de cardio) + funcional',
                        prefixIcon: Icon(Icons.notes_rounded, size: 18),
                      ),
                    ),
                    const SizedBox(height: 12),
                    // Botones para añadir Bloque de Musculación o Circuito (EMOM/AMRAP/Rondas/HIIT)
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        FilledButton.tonalIcon(
                          onPressed: () => _showCreateOrEditBlockDialog(
                            dayIdx,
                            initialType: 'strength',
                          ),
                          icon: const Icon(Icons.fitness_center_rounded,
                              size: 17),
                          label: const Text('+ Bloque Musculación'),
                        ),
                        OutlinedButton.icon(
                          style: OutlinedButton.styleFrom(
                            foregroundColor: const Color(0xFF00E5FF),
                            side: const BorderSide(color: Color(0xFF00E5FF)),
                          ),
                          onPressed: () => _showCreateOrEditBlockDialog(
                            dayIdx,
                            initialType: 'emom',
                          ),
                          icon: const Icon(Icons.timer_rounded, size: 17),
                          label: const Text('+ Circuito (EMOM / AMRAP / HIIT)'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    if (edDay.blocks.isEmpty)
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: const Color(0xFF111622),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.white12),
                        ),
                        child: const Text(
                          'Agrega un Bloque de Musculación o un Circuito (EMOM, AMRAP, Rondas, HIIT) para organizar este día.',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.white54, fontSize: 13),
                        ),
                      )
                    else
                      ...List.generate(edDay.blocks.length, (blockIdx) {
                        final blk = edDay.blocks[blockIdx];
                        final color = blockTypeColor(blk.blockType);
                        final tempModel = RoutineBlock(
                          name: blk.name,
                          blockType: blk.blockType,
                          durationMinutes: blk.durationMinutes,
                          rounds: blk.rounds,
                          workSeconds: blk.workSeconds,
                          restSeconds: blk.restSeconds,
                        );

                        return Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: const Color(0xFF111622),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: color.withOpacity(0.45),
                              width: 1.2,
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    blockTypeIcon(blk.blockType),
                                    color: color,
                                    size: 18,
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          blk.name,
                                          style: TextStyle(
                                            color: color,
                                            fontWeight: FontWeight.w800,
                                            fontSize: 14.5,
                                          ),
                                        ),
                                        Text(
                                          tempModel.typeBadgeLabel,
                                          style: const TextStyle(
                                            color: Colors.white60,
                                            fontSize: 11.5,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  IconButton(
                                    tooltip: 'Editar configuración del bloque',
                                    visualDensity: VisualDensity.compact,
                                    icon: const Icon(Icons.tune_rounded,
                                        size: 19, color: Colors.white70),
                                    onPressed: () =>
                                        _showCreateOrEditBlockDialog(
                                      dayIdx,
                                      blockIdx: blockIdx,
                                    ),
                                  ),
                                  if (blockIdx > 0)
                                    IconButton(
                                      tooltip: 'Subir bloque',
                                      visualDensity: VisualDensity.compact,
                                      icon: const Icon(Icons.arrow_upward,
                                          size: 18, color: Colors.white54),
                                      onPressed: () {
                                        setState(() {
                                          final moved = edDay.blocks
                                              .removeAt(blockIdx);
                                          edDay.blocks
                                              .insert(blockIdx - 1, moved);
                                        });
                                      },
                                    ),
                                  IconButton(
                                    tooltip: 'Eliminar bloque',
                                    visualDensity: VisualDensity.compact,
                                    icon: const Icon(Icons.delete_outline,
                                        size: 19, color: Colors.redAccent),
                                    onPressed: () {
                                      setState(() {
                                        edDay.blocks.removeAt(blockIdx);
                                      });
                                    },
                                  ),
                                ],
                              ),
                              if (blk.notes.isNotEmpty) ...[
                                const SizedBox(height: 4),
                                Text(
                                  blk.notes,
                                  style: const TextStyle(
                                    color: Colors.white54,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                              const SizedBox(height: 10),
                              if (blk.exercises.isEmpty)
                                const Padding(
                                  padding: EdgeInsets.symmetric(vertical: 6),
                                  child: Text(
                                    'Sin ejercicios aún en este bloque.',
                                    style: TextStyle(
                                      color: Colors.white38,
                                      fontSize: 12.5,
                                    ),
                                  ),
                                )
                              else
                                ...List.generate(blk.exercises.length, (exIdx) {
                                  final item = blk.exercises[exIdx];
                                  final ex = item.exercise;
                                  final pillText = blk.isCircuit
                                      ? item.targetReps
                                      : '${item.targetSets} series × ${item.targetReps}';
                                  return Container(
                                    margin: const EdgeInsets.only(bottom: 7),
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 8),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF172032),
                                      borderRadius: BorderRadius.circular(10),
                                      border: Border.all(
                                          color: const Color(0xFF253047)),
                                    ),
                                    child: Row(
                                      children: [
                                        Text(
                                          '${exIdx + 1}.',
                                          style: TextStyle(
                                            color: color,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                ex?.name ?? 'Ejercicio',
                                                style: const TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  color: Colors.white,
                                                  fontSize: 13.5,
                                                ),
                                              ),
                                              Text(
                                                '${ex?.equipment ?? ""} • ${ex?.muscleGroup ?? ""}${item.notes.isNotEmpty ? " • ${item.notes}" : ""}',
                                                style: const TextStyle(
                                                  color: Colors.white60,
                                                  fontSize: 11.5,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        InkWell(
                                          onTap: () =>
                                              _editExerciseInBlockDialog(
                                                  dayIdx, blockIdx, exIdx),
                                          borderRadius:
                                              BorderRadius.circular(8),
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 9,
                                              vertical: 5,
                                            ),
                                            decoration: BoxDecoration(
                                              color: color.withOpacity(0.15),
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                              border: Border.all(
                                                color: color.withOpacity(0.5),
                                              ),
                                            ),
                                            child: Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Text(
                                                  pillText,
                                                  style: TextStyle(
                                                    color: color,
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 12,
                                                  ),
                                                ),
                                                const SizedBox(width: 4),
                                                Icon(
                                                  Icons.edit,
                                                  size: 12,
                                                  color: color,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        IconButton(
                                          tooltip: 'Quitar ejercicio',
                                          visualDensity: VisualDensity.compact,
                                          icon: const Icon(
                                            Icons.remove_circle_outline,
                                            color: Colors.redAccent,
                                            size: 19,
                                          ),
                                          onPressed: () {
                                            setState(() {
                                              blk.exercises.removeAt(exIdx);
                                            });
                                          },
                                        ),
                                      ],
                                    ),
                                  );
                                }),
                              const SizedBox(height: 6),
                              Align(
                                alignment: Alignment.centerRight,
                                child: TextButton.icon(
                                  onPressed: () =>
                                      _addExerciseToBlock(dayIdx, blockIdx),
                                  icon: Icon(Icons.add_circle_outline,
                                      size: 17, color: color),
                                  label: Text(
                                    blk.isCircuit
                                        ? 'Añadir Estación / Ejercicio'
                                        : 'Añadir Ejercicio al Bloque',
                                    style: TextStyle(
                                      color: color,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                  ],
                ),
              ),
            );
          }),
          const SizedBox(height: 30),
        ],
      ),
    );
  }
}

class _EditableRoutineDay {
  final TextEditingController nameCtrl;
  final TextEditingController notesCtrl;
  final List<_EditableRoutineBlock> blocks;

  _EditableRoutineDay({
    required this.nameCtrl,
    required this.notesCtrl,
    required this.blocks,
  });
}

class _EditableRoutineBlock {
  final String name;
  final String blockType;
  final int? durationMinutes;
  final int? rounds;
  final int? workSeconds;
  final int? restSeconds;
  final String notes;
  final List<RoutineExerciseItem> exercises;

  _EditableRoutineBlock({
    required this.name,
    required this.blockType,
    this.durationMinutes,
    this.rounds,
    this.workSeconds,
    this.restSeconds,
    this.notes = '',
    required this.exercises,
  });

  bool get isCircuit => blockType != 'strength';
}
