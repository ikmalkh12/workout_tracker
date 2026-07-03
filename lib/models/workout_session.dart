import 'package:hive/hive.dart';
import 'exercise.dart';
part 'workout_session.g.dart';

@HiveType(typeId: 1)
class WorkoutSession {
  @HiveField(0)
  String id;

  @HiveField(1)
  String name;

  @HiveField(2)
  DateTime date;

  @HiveField(3)
  List<Exercise> exercises;

  @HiveField(4) // <--- Field baru untuk kalori
  int caloriesBurned;

  WorkoutSession({
    required this.id,
    required this.name,
    required this.date,
    required this.exercises,
    this.caloriesBurned = 0, // <--- Parameter ini yang dicari oleh Flutter
  });
}