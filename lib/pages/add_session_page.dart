import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/exercise.dart';
import '../models/set_detail.dart';
import '../models/workout_session.dart';
import '../providers/workout_provider.dart';
import '../data/exercise_data.dart';
import 'exercise_selection_page.dart';

class _SetForm {
  TextEditingController weightController = TextEditingController();
  TextEditingController repsController = TextEditingController();
}

class _ExerciseForm {
  String? selectedExerciseName;
  List<_SetForm> sets = [];
}

class AddSessionPage extends StatefulWidget {
  final WorkoutSession? sessionToEdit;

  const AddSessionPage({super.key, this.sessionToEdit});

  @override
  State<AddSessionPage> createState() => _AddSessionPageState();
}

class _AddSessionPageState extends State<AddSessionPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _sessionNameController = TextEditingController();
  final List<_ExerciseForm> _exercises = [];

  bool get _isEditMode => widget.sessionToEdit != null;

  @override
  void initState() {
    super.initState();
    if (_isEditMode) {
      _sessionNameController.text = widget.sessionToEdit!.name;
      for (var exercise in widget.sessionToEdit!.exercises) {
        var exForm = _ExerciseForm()..selectedExerciseName = exercise.name;
        for (var setDetail in exercise.sets) {
          var setForm = _SetForm()
            ..weightController.text = setDetail.weight.toString()
            ..repsController.text = setDetail.reps.toString();
          exForm.sets.add(setForm);
        }
        _exercises.add(exForm);
      }
    } else {
      _addExercise();
    }
  }

  void _addExercise() {
    setState(() {
      _exercises.add(_ExerciseForm()..sets.add(_SetForm()));
    });
  }

  void _addSet(_ExerciseForm exerciseForm) {
    setState(() {
      exerciseForm.sets.add(_SetForm());
    });
  }

  // FUNGSI CEK CARDIO
  bool _isCardio(String? exerciseName) {
    if (exerciseName == null) return false;
    try {
      return gymExercises.firstWhere((e) => e.name == exerciseName).category == 'Cardio';
    } catch (e) {
      return false;
    }
  }

  // UPDATE RUMUS KALORI
  double _getBurnRate(String exerciseName, bool isCardio) {
    if (isCardio) return 8.0; // Cardio membakar sekitar 8 kalori per MENIT
    
    try {
      final category = gymExercises.firstWhere((e) => e.name == exerciseName).category;
      switch (category) {
        case 'Kaki': return 0.8; // Per repetisi
        case 'Punggung': return 0.6;
        case 'Dada': return 0.6;
        case 'Bahu': return 0.4;
        case 'Lengan': return 0.3;
        case 'Perut': return 0.3;
        default: return 0.5;
      }
    } catch (e) {
      return 0.5;
    }
  }

  void _saveSession() {
    if (_formKey.currentState!.validate()) {
      double totalCalculatedCalories = 0;

      List<Exercise> finalExercises = _exercises.map((exForm) {
        String exName = exForm.selectedExerciseName ?? 'Gerakan Kustom';
        bool isCardio = _isCardio(exName);
        double burnRate = _getBurnRate(exName, isCardio);
        
        List<SetDetail> finalSets = exForm.sets.map((setForm) {
          int repsOrMinutes = int.tryParse(setForm.repsController.text) ?? 0;
          totalCalculatedCalories += (repsOrMinutes * burnRate); 
          
          return SetDetail(
            weight: isCardio ? 0 : (int.tryParse(setForm.weightController.text) ?? 0), // Cardio otomatis bebannya 0
            reps: repsOrMinutes,
          );
        }).toList();

        return Exercise(name: exName, sets: finalSets);
      }).toList();

      final session = WorkoutSession(
        id: _isEditMode ? widget.sessionToEdit!.id : DateTime.now().millisecondsSinceEpoch.toString(),
        name: _sessionNameController.text,
        date: _isEditMode ? widget.sessionToEdit!.date : DateTime.now(),
        exercises: finalExercises,
        caloriesBurned: totalCalculatedCalories.round(),
      );

      if (_isEditMode) {
        context.read<WorkoutProvider>().updateSession(session);
      } else {
        context.read<WorkoutProvider>().addSession(session);
      }
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        title: Text(_isEditMode ? 'Edit Sesi' : 'Tambah Sesi', style: const TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(icon: Icon(Icons.check, color: colorScheme.secondary, size: 28), onPressed: _saveSession),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _sessionNameController,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              decoration: InputDecoration(
                hintText: 'Nama Sesi (Misal: Leg Day)',
                hintStyle: TextStyle(color: Colors.white.withValues(alpha: 0.3)),
                border: InputBorder.none,
              ),
              validator: (value) => value!.isEmpty ? 'Wajib diisi' : null,
            ),
            const SizedBox(height: 24),
            
            ..._exercises.asMap().entries.map((entry) {
              final exIndex = entry.key;
              final exForm = entry.value;
              final bool isCardio = _isCardio(exForm.selectedExerciseName);

              return Card(
                color: colorScheme.surface,
                margin: const EdgeInsets.only(bottom: 24),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: InkWell(
                              onTap: () async {
                                final selectedName = await Navigator.push(context, MaterialPageRoute(builder: (context) => const ExerciseSelectionPage()));
                                if (selectedName != null) {
                                  setState(() { exForm.selectedExerciseName = selectedName; });
                                }
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                                decoration: BoxDecoration(
                                  color: colorScheme.primary.withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: colorScheme.primary.withValues(alpha: 0.3)),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(child: Text(exForm.selectedExerciseName ?? 'Pilih Gerakan...', style: TextStyle(fontSize: 16, color: exForm.selectedExerciseName == null ? Colors.white54 : colorScheme.primary, fontWeight: FontWeight.bold), overflow: TextOverflow.ellipsis)),
                                    Icon(Icons.search, color: colorScheme.primary),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          if (_exercises.length > 1)
                            IconButton(icon: const Icon(Icons.delete, color: Colors.redAccent), onPressed: () => setState(() => _exercises.removeAt(exIndex))),
                        ],
                      ),
                      const SizedBox(height: 16),
                      const Divider(),
                      
                      // LOGIKA FORM RAPI MENGHILANGKAN BEBAN JIKA CARDIO
                      ...exForm.sets.asMap().entries.map((setEntry) {
                        final setIndex = setEntry.key;
                        final setForm = setEntry.value;

                        return Padding(
                          padding: const EdgeInsets.only(bottom: 8.0),
                          child: Row(
                            children: [
                              Container(width: 30, alignment: Alignment.centerLeft, child: Text('${setIndex + 1}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16))),
                              
                              if (!isCardio) ...[
                                Expanded(child: TextFormField(controller: setForm.weightController, keyboardType: TextInputType.number, decoration: _inputDecoration('Beban (kg)'))),
                                const SizedBox(width: 12),
                              ],
                              
                              Expanded(child: TextFormField(controller: setForm.repsController, keyboardType: TextInputType.number, decoration: _inputDecoration(isCardio ? 'Durasi (Menit)' : 'Reps'))),
                              
                              IconButton(icon: const Icon(Icons.close, size: 18, color: Colors.white54), onPressed: exForm.sets.length > 1 ? () => setState(() => exForm.sets.removeAt(setIndex)) : null)
                            ],
                          ),
                        );
                      }),
                      const SizedBox(height: 8),
                      TextButton.icon(
                        onPressed: () => _addSet(exForm),
                        icon: const Icon(Icons.add, size: 18),
                        label: Text(isCardio ? 'Tambah Sesi Menit' : 'Tambah Set'),
                        style: TextButton.styleFrom(foregroundColor: colorScheme.secondary),
                      ),
                    ],
                  ),
                ),
              );
            }),
            ElevatedButton.icon(
              onPressed: _addExercise,
              icon: const Icon(Icons.add, color: Colors.black),
              label: const Text('Tambah Gerakan', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
              style: ElevatedButton.styleFrom(backgroundColor: colorScheme.primary, padding: const EdgeInsets.symmetric(vertical: 16), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      labelStyle: TextStyle(color: Colors.white.withValues(alpha: 0.5), fontSize: 13),
      filled: true,
      fillColor: Colors.white.withValues(alpha: 0.05),
      isDense: true,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
    );
  }
}