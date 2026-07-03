import 'package:flutter/material.dart';
import '../data/exercise_data.dart';

class ExerciseSelectionPage extends StatefulWidget {
  const ExerciseSelectionPage({super.key});

  @override
  State<ExerciseSelectionPage> createState() => _ExerciseSelectionPageState();
}

class _ExerciseSelectionPageState extends State<ExerciseSelectionPage> {
  String _searchQuery = '';
  String _selectedCategory = 'Semua';
  
  final List<String> _categories = ['Semua', 'Dada', 'Punggung', 'Kaki', 'Bahu', 'Lengan', 'Perut', 'Cardio'];

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    // Logika Filter dan Pencarian
    List<ExerciseItem> filteredExercises = gymExercises.where((exercise) {
      final matchesSearch = exercise.name.toLowerCase().contains(_searchQuery.toLowerCase());
      final matchesCategory = _selectedCategory == 'Semua' || exercise.category == _selectedCategory;
      return matchesSearch && matchesCategory;
    }).toList();

    return Scaffold(
      backgroundColor: colorScheme.surface, // <-- Sudah diganti dari background ke surface
      appBar: AppBar(
        title: const Text('Pilih Gerakan', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              onChanged: (value) => setState(() => _searchQuery = value),
              decoration: InputDecoration(
                hintText: 'Cari gerakan (misal: Squat)...',
                prefixIcon: Icon(Icons.search, color: colorScheme.secondary),
                filled: true,
                fillColor: colorScheme.surface,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
              ),
            ),
          ),
          
          // Kategori (Filter)
          SizedBox(
            height: 50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _categories.length,
              itemBuilder: (context, index) {
                final category = _categories[index];
                final isSelected = category == _selectedCategory;
                return Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: ChoiceChip(
                    label: Text(category, style: TextStyle(fontWeight: FontWeight.bold, color: isSelected ? Colors.black : Colors.white70)),
                    selected: isSelected,
                    selectedColor: colorScheme.secondary,
                    backgroundColor: colorScheme.surface,
                    onSelected: (selected) {
                      setState(() => _selectedCategory = category);
                    },
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 16),

          // Daftar Gerakan
          Expanded(
            child: ListView.builder(
              itemCount: filteredExercises.length,
              itemBuilder: (context, index) {
                final exercise = filteredExercises[index];
                return ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                  leading: Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: exercise.color.withValues(alpha: 0.2), // <-- Sudah diganti menggunakan .withValues
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(exercise.icon, color: exercise.color),
                  ),
                  title: Text(exercise.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  subtitle: Text(exercise.category, style: TextStyle(color: Colors.white.withValues(alpha: 0.5))), // <-- Sudah diganti menggunakan .withValues
                  trailing: Icon(Icons.chevron_right, color: colorScheme.secondary),
                  onTap: () {
                    // Kembalikan nama gerakan yang dipilih ke halaman sebelumnya
                    Navigator.pop(context, exercise.name);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}