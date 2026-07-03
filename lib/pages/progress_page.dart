import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import '../models/workout_session.dart';
import '../providers/workout_provider.dart';
import '../data/exercise_data.dart'; // Import daftar gerakan master

class ProgressPage extends StatefulWidget {
  const ProgressPage({super.key});

  @override
  State<ProgressPage> createState() => _ProgressPageState();
}

class _ProgressPageState extends State<ProgressPage> {
  String? _selectedExercise;

  @override
  void initState() {
    super.initState();
    // Default pilihan pertama kali buka halaman adalah gerakan pertama di list
    _selectedExercise = gymExercises.first.name; 
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final sessions = context.watch<WorkoutProvider>().sessions;

    // Urutkan sesi dari yang terlama ke terbaru
    final List<WorkoutSession> sortedSessions = List.from(sessions)
      ..sort((a, b) => a.date.compareTo(b.date));

    final List<FlSpot> spots = [];
    final List<String> dates = [];
    double maxWeight = 0;

    int index = 0;
    // Cari data berdasarkan gerakan yang dipilih
    for (var session in sortedSessions) {
      for (var exercise in session.exercises) {
        if (exercise.name == _selectedExercise) {
          int maxSessionWeight = 0;
          for (var setDetail in exercise.sets) {
            if (setDetail.weight > maxSessionWeight) {
              maxSessionWeight = setDetail.weight;
            }
          }
          
          spots.add(FlSpot(index.toDouble(), maxSessionWeight.toDouble()));
          dates.add('${session.date.day}/${session.date.month}');
          if (maxSessionWeight > maxWeight) maxWeight = maxSessionWeight.toDouble();
          index++;
          break; 
        }
      }
    }

    return Scaffold(
      backgroundColor: colorScheme.surface, // <-- Diganti dari background ke surface
      appBar: AppBar(
        title: const Text('Grafik Progres', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Dropdown List Gerakan dari exercise_data.dart
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: colorScheme.surface,
                borderRadius: BorderRadius.circular(12),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: _selectedExercise,
                  dropdownColor: colorScheme.surface,
                  isExpanded: true,
                  icon: Icon(Icons.keyboard_arrow_down, color: colorScheme.primary),
                  items: gymExercises.map((ExerciseItem exercise) {
                    return DropdownMenuItem<String>(
                      value: exercise.name,
                      child: Text(exercise.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    setState(() {
                      _selectedExercise = newValue;
                    });
                  },
                ),
              ),
            ),
            const SizedBox(height: 40),
            
            // Tampilan jika belum ada riwayat latihan untuk gerakan tersebut
            if (spots.isEmpty)
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.show_chart, size: 80, color: Colors.white.withValues(alpha: 0.1)), // <-- Diganti dengan withValues
                      const SizedBox(height: 16),
                      Text(
                        'Belum ada data progres\nuntuk gerakan $_selectedExercise.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.white.withValues(alpha: 0.5), fontSize: 16), // <-- Diganti dengan withValues
                      ),
                    ],
                  ),
                ),
              )
            else
              // Tampilan Grafik
              Expanded(
                child: Container(
                  padding: const EdgeInsets.only(right: 20, left: 10, top: 24, bottom: 10),
                  decoration: BoxDecoration(
                    color: colorScheme.surface,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(color: Colors.black.withValues(alpha: 0.2), blurRadius: 8, offset: const Offset(0, 4)), // <-- Diganti dengan withValues
                    ],
                  ),
                  child: LineChart(
                    LineChartData(
                      gridData: FlGridData(
                        show: true,
                        drawVerticalLine: false,
                        horizontalInterval: 10,
                        getDrawingHorizontalLine: (value) {
                          return FlLine(color: Colors.white.withValues(alpha: 0.1), strokeWidth: 1); // <-- Diganti dengan withValues
                        },
                      ),
                      titlesData: FlTitlesData(
                        show: true,
                        rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                        topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                        bottomTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            reservedSize: 30,
                            interval: 1,
                            getTitlesWidget: (value, meta) {
                              if (value.toInt() >= 0 && value.toInt() < dates.length) {
                                return Padding(
                                  padding: const EdgeInsets.only(top: 8.0),
                                  child: Text(
                                    dates[value.toInt()],
                                    style: TextStyle(color: Colors.white.withValues(alpha: 0.5), fontSize: 12), // <-- Diganti dengan withValues
                                  ),
                                );
                              }
                              return const Text('');
                            },
                          ),
                        ),
                        leftTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            reservedSize: 40,
                            getTitlesWidget: (value, meta) {
                              return Text(
                                '${value.toInt()} kg',
                                style: TextStyle(color: Colors.white.withValues(alpha: 0.5), fontSize: 12), // <-- Diganti dengan withValues
                              );
                            },
                          ),
                        ),
                      ),
                      borderData: FlBorderData(show: false),
                      minX: 0,
                      maxX: (spots.length - 1).toDouble() < 1 ? 1 : (spots.length - 1).toDouble(), // Cegah error jika spot cuma 1
                      minY: 0,
                      maxY: maxWeight + 20,
                      lineBarsData: [
                        LineChartBarData(
                          spots: spots,
                          isCurved: true,
                          color: colorScheme.primary,
                          barWidth: 4,
                          isStrokeCapRound: true,
                          dotData: FlDotData(
                            show: true,
                            getDotPainter: (spot, percent, barData, index) {
                              return FlDotCirclePainter(
                                radius: 4,
                                color: colorScheme.secondary,
                                strokeWidth: 2,
                                strokeColor: colorScheme.surface, // <-- Diganti dari background ke surface
                              );
                            },
                          ),
                          belowBarData: BarAreaData(
                            show: true,
                            color: colorScheme.primary.withValues(alpha: 0.2), // <-- Diganti dengan withValues
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}