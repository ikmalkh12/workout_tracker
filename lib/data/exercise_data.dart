import 'package:flutter/material.dart';

class ExerciseItem {
  final String name;
  final String category;
  final IconData icon;
  final Color color;

  ExerciseItem({required this.name, required this.category, required this.icon, required this.color});
}

// Daftar SANGAT LENGKAP gerakan gym yang sudah disortir per kategori
final List<ExerciseItem> gymExercises = [
  // ================= DADA (CHEST) =================
  ExerciseItem(name: 'Barbell Bench Press', category: 'Dada', icon: Icons.fitness_center, color: Colors.blueAccent),
  ExerciseItem(name: 'Incline Barbell Bench Press', category: 'Dada', icon: Icons.fitness_center, color: Colors.blueAccent),
  ExerciseItem(name: 'Decline Barbell Bench Press', category: 'Dada', icon: Icons.fitness_center, color: Colors.blueAccent),
  ExerciseItem(name: 'Dumbbell Bench Press', category: 'Dada', icon: Icons.fitness_center, color: Colors.blueAccent),
  ExerciseItem(name: 'Incline Dumbbell Press', category: 'Dada', icon: Icons.fitness_center, color: Colors.blueAccent),
  ExerciseItem(name: 'Decline Dumbbell Press', category: 'Dada', icon: Icons.fitness_center, color: Colors.blueAccent),
  ExerciseItem(name: 'Pec Deck Fly (Machine)', category: 'Dada', icon: Icons.open_in_full, color: Colors.blueAccent),
  ExerciseItem(name: 'Cable Crossover', category: 'Dada', icon: Icons.compare_arrows, color: Colors.blueAccent),
  ExerciseItem(name: 'Dumbbell Pullover', category: 'Dada', icon: Icons.fitness_center, color: Colors.blueAccent),
  ExerciseItem(name: 'Chest Dips', category: 'Dada', icon: Icons.accessibility_new, color: Colors.blueAccent),
  ExerciseItem(name: 'Machine Chest Press', category: 'Dada', icon: Icons.dashboard, color: Colors.blueAccent),
  ExerciseItem(name: 'Push Up', category: 'Dada', icon: Icons.accessibility_new, color: Colors.blueAccent),

  // ================= PUNGGUNG (BACK) =================
  ExerciseItem(name: 'Deadlift', category: 'Punggung', icon: Icons.fitness_center, color: Colors.green),
  ExerciseItem(name: 'Pull Up', category: 'Punggung', icon: Icons.arrow_upward, color: Colors.green),
  ExerciseItem(name: 'Chin Up', category: 'Punggung', icon: Icons.arrow_upward, color: Colors.green),
  ExerciseItem(name: 'Lat Pulldown', category: 'Punggung', icon: Icons.arrow_downward, color: Colors.green),
  ExerciseItem(name: 'Barbell Row', category: 'Punggung', icon: Icons.fitness_center, color: Colors.green),
  ExerciseItem(name: 'Dumbbell Row', category: 'Punggung', icon: Icons.fitness_center, color: Colors.green),
  ExerciseItem(name: 'Seated Cable Row', category: 'Punggung', icon: Icons.linear_scale, color: Colors.green),
  ExerciseItem(name: 'T-Bar Row', category: 'Punggung', icon: Icons.fitness_center, color: Colors.green),
  ExerciseItem(name: 'Straight Arm Pulldown', category: 'Punggung', icon: Icons.arrow_downward, color: Colors.green),
  ExerciseItem(name: 'Back Extension', category: 'Punggung', icon: Icons.accessibility_new, color: Colors.green),
  ExerciseItem(name: 'Rack Pull', category: 'Punggung', icon: Icons.fitness_center, color: Colors.green),

  // ================= KAKI (LEGS) =================
  ExerciseItem(name: 'Barbell Squat', category: 'Kaki', icon: Icons.directions_walk, color: Colors.orange),
  ExerciseItem(name: 'Front Squat', category: 'Kaki', icon: Icons.directions_walk, color: Colors.orange),
  ExerciseItem(name: 'Goblet Squat', category: 'Kaki', icon: Icons.fitness_center, color: Colors.orange),
  ExerciseItem(name: 'Hack Squat (Machine)', category: 'Kaki', icon: Icons.airline_seat_recline_extra, color: Colors.orange),
  ExerciseItem(name: 'Leg Press', category: 'Kaki', icon: Icons.airline_seat_legroom_extra, color: Colors.orange),
  ExerciseItem(name: 'Lunges (Dumbbell/Barbell)', category: 'Kaki', icon: Icons.directions_walk, color: Colors.orange),
  ExerciseItem(name: 'Bulgarian Split Squat', category: 'Kaki', icon: Icons.directions_walk, color: Colors.orange),
  ExerciseItem(name: 'Leg Extension', category: 'Kaki', icon: Icons.airline_seat_legroom_normal, color: Colors.orange),
  ExerciseItem(name: 'Lying Leg Curl', category: 'Kaki', icon: Icons.airline_seat_legroom_reduced, color: Colors.orange),
  ExerciseItem(name: 'Seated Leg Curl', category: 'Kaki', icon: Icons.airline_seat_legroom_reduced, color: Colors.orange),
  ExerciseItem(name: 'Romanian Deadlift (RDL)', category: 'Kaki', icon: Icons.fitness_center, color: Colors.orange),
  ExerciseItem(name: 'Stiff-Legged Deadlift', category: 'Kaki', icon: Icons.fitness_center, color: Colors.orange),
  ExerciseItem(name: 'Barbell Hip Thrust', category: 'Kaki', icon: Icons.airline_seat_flat, color: Colors.orange),
  ExerciseItem(name: 'Glute Kickback (Cable/Machine)', category: 'Kaki', icon: Icons.sports_gymnastics, color: Colors.orange),
  ExerciseItem(name: 'Standing Calf Raise', category: 'Kaki', icon: Icons.height, color: Colors.orange),
  ExerciseItem(name: 'Seated Calf Raise', category: 'Kaki', icon: Icons.height, color: Colors.orange),

  // ================= BAHU (SHOULDERS) =================
  ExerciseItem(name: 'Overhead Press (OHP)', category: 'Bahu', icon: Icons.fitness_center, color: Colors.purpleAccent),
  ExerciseItem(name: 'Seated Dumbbell Press', category: 'Bahu', icon: Icons.fitness_center, color: Colors.purpleAccent),
  ExerciseItem(name: 'Arnold Press', category: 'Bahu', icon: Icons.sync, color: Colors.purpleAccent),
  ExerciseItem(name: 'Lateral Raise (Dumbbell)', category: 'Bahu', icon: Icons.open_with, color: Colors.purpleAccent),
  ExerciseItem(name: 'Cable Lateral Raise', category: 'Bahu', icon: Icons.open_with, color: Colors.purpleAccent),
  ExerciseItem(name: 'Front Raise', category: 'Bahu', icon: Icons.pan_tool, color: Colors.purpleAccent),
  ExerciseItem(name: 'Reverse Pec Deck Fly (Rear Delt)', category: 'Bahu', icon: Icons.open_in_full, color: Colors.purpleAccent),
  ExerciseItem(name: 'Face Pull (Cable)', category: 'Bahu', icon: Icons.compare_arrows, color: Colors.purpleAccent),
  ExerciseItem(name: 'Upright Row', category: 'Bahu', icon: Icons.arrow_upward, color: Colors.purpleAccent),
  ExerciseItem(name: 'Dumbbell Shrugs', category: 'Bahu', icon: Icons.unfold_more, color: Colors.purpleAccent),

  // ================= LENGAN (ARMS) =================
  // Biceps
  ExerciseItem(name: 'Barbell Bicep Curl', category: 'Lengan', icon: Icons.fitness_center, color: Colors.redAccent),
  ExerciseItem(name: 'Dumbbell Bicep Curl', category: 'Lengan', icon: Icons.fitness_center, color: Colors.redAccent),
  ExerciseItem(name: 'Hammer Curl', category: 'Lengan', icon: Icons.fitness_center, color: Colors.redAccent),
  ExerciseItem(name: 'Preacher Curl', category: 'Lengan', icon: Icons.fitness_center, color: Colors.redAccent),
  ExerciseItem(name: 'Cable Bicep Curl', category: 'Lengan', icon: Icons.linear_scale, color: Colors.redAccent),
  ExerciseItem(name: 'Concentration Curl', category: 'Lengan', icon: Icons.fitness_center, color: Colors.redAccent),
  // Triceps
  ExerciseItem(name: 'Tricep Pushdown (Cable)', category: 'Lengan', icon: Icons.arrow_downward, color: Colors.redAccent),
  ExerciseItem(name: 'Tricep Rope Extension', category: 'Lengan', icon: Icons.arrow_downward, color: Colors.redAccent),
  ExerciseItem(name: 'Skull Crusher', category: 'Lengan', icon: Icons.fitness_center, color: Colors.redAccent),
  ExerciseItem(name: 'Overhead Tricep Extension', category: 'Lengan', icon: Icons.arrow_upward, color: Colors.redAccent),
  ExerciseItem(name: 'Close Grip Bench Press', category: 'Lengan', icon: Icons.fitness_center, color: Colors.redAccent),
  ExerciseItem(name: 'Tricep Dips', category: 'Lengan', icon: Icons.accessibility_new, color: Colors.redAccent),
  ExerciseItem(name: 'Dumbbell Kickback', category: 'Lengan', icon: Icons.fitness_center, color: Colors.redAccent),
  // Forearms
  ExerciseItem(name: 'Wrist Curl', category: 'Lengan', icon: Icons.gesture, color: Colors.redAccent),
  ExerciseItem(name: 'Reverse Wrist Curl', category: 'Lengan', icon: Icons.gesture, color: Colors.redAccent),

  // ================= PERUT (CORE) =================
  ExerciseItem(name: 'Crunch', category: 'Perut', icon: Icons.airline_seat_flat, color: Colors.teal),
  ExerciseItem(name: 'Sit Up', category: 'Perut', icon: Icons.airline_seat_flat, color: Colors.teal),
  ExerciseItem(name: 'Plank', category: 'Perut', icon: Icons.horizontal_rule, color: Colors.teal),
  ExerciseItem(name: 'Side Plank', category: 'Perut', icon: Icons.horizontal_rule, color: Colors.teal),
  ExerciseItem(name: 'Hanging Leg Raise', category: 'Perut', icon: Icons.accessibility_new, color: Colors.teal),
  ExerciseItem(name: 'Lying Leg Raise', category: 'Perut', icon: Icons.airline_seat_flat, color: Colors.teal),
  ExerciseItem(name: 'Russian Twist', category: 'Perut', icon: Icons.screen_rotation, color: Colors.teal),
  ExerciseItem(name: 'Cable Crunch', category: 'Perut', icon: Icons.arrow_downward, color: Colors.teal),
  ExerciseItem(name: 'Ab Wheel Rollout', category: 'Perut', icon: Icons.sports_gymnastics, color: Colors.teal),
  ExerciseItem(name: 'Bicycle Crunch', category: 'Perut', icon: Icons.directions_bike, color: Colors.teal),
  ExerciseItem(name: 'V-Up', category: 'Perut', icon: Icons.change_history, color: Colors.teal),

  // ================= CARDIO / FULL BODY =================
  ExerciseItem(name: 'Treadmill (Lari/Jalan)', category: 'Cardio', icon: Icons.directions_run, color: Colors.pinkAccent),
  ExerciseItem(name: 'Sepeda Statis', category: 'Cardio', icon: Icons.directions_bike, color: Colors.pinkAccent),
  ExerciseItem(name: 'Elliptical Machine', category: 'Cardio', icon: Icons.directions_walk, color: Colors.pinkAccent),
  ExerciseItem(name: 'Stair Climber', category: 'Cardio', icon: Icons.stairs, color: Colors.pinkAccent),
  ExerciseItem(name: 'Rowing Machine', category: 'Cardio', icon: Icons.rowing, color: Colors.pinkAccent),
  ExerciseItem(name: 'Burpees', category: 'Cardio', icon: Icons.accessibility_new, color: Colors.pinkAccent),
  ExerciseItem(name: 'Jumping Jacks', category: 'Cardio', icon: Icons.accessibility_new, color: Colors.pinkAccent),
  ExerciseItem(name: 'Kettlebell Swing', category: 'Cardio', icon: Icons.fitness_center, color: Colors.pinkAccent),
];