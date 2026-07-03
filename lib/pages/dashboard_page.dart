import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/workout_provider.dart';
import '../providers/auth_provider.dart';
import 'add_session_page.dart';
import 'settings_page.dart';
import 'history_page.dart';
import 'session_detail_page.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final sessions = context.watch<WorkoutProvider>().sessions;
    final user = context.watch<AuthProvider>().currentUser;
    
    int totalExercises = 0;
    int totalCalories = 0;
    
    for (var session in sessions) {
      totalExercises += session.exercises.length;
      totalCalories += session.caloriesBurned;
    }

    // Mengambil 3 sesi terakhir untuk mengisi ruang kosong di beranda
    final recentSessions = List.from(sessions)..sort((a, b) => b.date.compareTo(a.date));
    final displaySessions = recentSessions.take(3).toList();

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // --- HEADER PROFIL ---
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Halo, ${user?.name ?? "Pengguna"}!', 
                        style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: colorScheme.onSurface)
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Mari capai targetmu hari ini.', 
                        style: TextStyle(color: colorScheme.onSurface.withValues(alpha: 0.6), fontSize: 16)
                      ),
                    ],
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => const SettingsPage()));
                    },
                    child: CircleAvatar(
                      radius: 28,
                      backgroundColor: colorScheme.primary.withValues(alpha: 0.1),
                      backgroundImage: user?.profileImagePath != null 
                          ? FileImage(File(user!.profileImagePath!)) 
                          : null,
                      child: user?.profileImagePath == null 
                          ? Icon(Icons.person, color: colorScheme.primary, size: 30) 
                          : null,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              
              // --- RINGKASAN STATISTIK (FLAT DESIGN) ---
              const Text('Ringkasan', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(child: _buildFlatStatCard('Sesi', sessions.length.toString(), Icons.event_note, Colors.blueAccent, colorScheme)),
                  const SizedBox(width: 12),
                  Expanded(child: _buildFlatStatCard('Gerakan', totalExercises.toString(), Icons.fitness_center, Colors.green, colorScheme)),
                  const SizedBox(width: 12),
                  Expanded(child: _buildFlatStatCard('Kalori', '$totalCalories', Icons.local_fire_department, Colors.orange, colorScheme)),
                ],
              ),
              
              const SizedBox(height: 32),
              
              // --- AKTIVITAS TERAKHIR ---
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Aktivitas Terakhir', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  TextButton(
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => const HistoryPage()));
                    },
                    child: Text('Lihat Semua', style: TextStyle(color: colorScheme.primary, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              
              if (displaySessions.isEmpty)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(32),
                  decoration: BoxDecoration(
                    color: colorScheme.onSurface.withValues(alpha: 0.03),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: colorScheme.onSurface.withValues(alpha: 0.05)),
                  ),
                  child: Column(
                    children: [
                      Icon(Icons.history, size: 48, color: colorScheme.onSurface.withValues(alpha: 0.2)),
                      const SizedBox(height: 16),
                      Text(
                        'Belum ada riwayat.\nAyo mulai latihan!', 
                        textAlign: TextAlign.center, 
                        style: TextStyle(color: colorScheme.onSurface.withValues(alpha: 0.4))
                      ),
                    ],
                  ),
                )
              else
                ...displaySessions.map((session) {
                   return Card(
                     elevation: 0,
                     margin: const EdgeInsets.only(bottom: 12),
                     color: colorScheme.onSurface.withValues(alpha: 0.03),
                     shape: RoundedRectangleBorder(
                       borderRadius: BorderRadius.circular(16),
                       side: BorderSide(color: colorScheme.onSurface.withValues(alpha: 0.05))
                     ),
                     child: InkWell(
                       borderRadius: BorderRadius.circular(16),
                       onTap: () {
                         Navigator.push(context, MaterialPageRoute(builder: (context) => SessionDetailPage(session: session)));
                       },
                       child: ListTile(
                         contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                         leading: Container(
                           padding: const EdgeInsets.all(10),
                           decoration: BoxDecoration(color: colorScheme.surface, borderRadius: BorderRadius.circular(12)),
                           child: Icon(Icons.fitness_center, color: colorScheme.primary),
                         ),
                         title: Text(session.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                         subtitle: Text('${session.exercises.length} Gerakan • ${session.caloriesBurned} Kkal'),
                         trailing: Icon(Icons.chevron_right, color: colorScheme.onSurface.withValues(alpha: 0.2)),
                       ),
                     ),
                   );
                }),

              const SizedBox(height: 32),
              
              // --- TOMBOL MULAI SESI (DENGAN ANIMASI) ---
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(context, PageRouteBuilder(
                      pageBuilder: (context, animation, secondaryAnimation) => const AddSessionPage(),
                      transitionsBuilder: (context, animation, secondaryAnimation, child) {
                        return SlideTransition(
                          position: Tween<Offset>(
                            begin: const Offset(0, 1), 
                            end: Offset.zero
                          ).animate(CurvedAnimation(parent: animation, curve: Curves.easeOutQuart)),
                          child: child,
                        );
                      },
                    ));
                  },
                  icon: const Icon(Icons.add),
                  label: const Text('Mulai Sesi Baru', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: colorScheme.primary,
                    foregroundColor: colorScheme.surface,
                    padding: const EdgeInsets.symmetric(vertical: 18),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    elevation: 0,
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFlatStatCard(String label, String value, IconData icon, Color iconColor, ColorScheme colorScheme) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colorScheme.onSurface.withValues(alpha: 0.03),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colorScheme.onSurface.withValues(alpha: 0.08)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: iconColor, size: 24),
          const SizedBox(height: 12),
          Text(value, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: colorScheme.onSurface)),
          Text(label, style: TextStyle(fontSize: 11, color: colorScheme.onSurface.withValues(alpha: 0.5), fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}