import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/workout_session.dart';
import '../providers/workout_provider.dart';
import 'add_session_page.dart';

class SessionDetailPage extends StatefulWidget {
  final WorkoutSession session;

  const SessionDetailPage({super.key, required this.session});

  @override
  State<SessionDetailPage> createState() => _SessionDetailPageState();
}

class _SessionDetailPageState extends State<SessionDetailPage> {
  Timer? _timer;
  int _seconds = 0;
  bool _isRunning = false;

  void _toggleTimer() {
    if (_isRunning) {
      _timer?.cancel();
    } else {
      _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
        setState(() {
          _seconds++;
        });
      });
    }
    setState(() {
      _isRunning = !_isRunning;
    });
  }

  void _resetTimer() {
    _timer?.cancel();
    setState(() {
      _seconds = 0;
      _isRunning = false;
    });
  }

  String get _formattedTime {
    int minutes = _seconds ~/ 60;
    int remainingSeconds = _seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${remainingSeconds.toString().padLeft(2, '0')}';
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _showDeleteDialog(BuildContext context, WorkoutSession currentSession) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: Theme.of(context).colorScheme.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Hapus Sesi?'),
        content: const Text('Data latihan ini akan dihapus permanen.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text('Batal', style: TextStyle(color: Theme.of(context).colorScheme.secondary)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
            onPressed: () {
              context.read<WorkoutProvider>().deleteSession(currentSession.id);
              Navigator.pop(dialogContext); // Tutup dialog
              Navigator.pop(context); // Kembali ke riwayat
            },
            child: const Text('Hapus', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    
    // Ambil data terbaru dari Provider agar halaman langsung update setelah diedit
    final currentSession = context.watch<WorkoutProvider>().sessions.firstWhere(
      (s) => s.id == widget.session.id,
      orElse: () => widget.session,
    );

    return Scaffold(
      backgroundColor: colorScheme.surface, // <-- Diganti dari background ke surface
      appBar: AppBar(
        title: Text(currentSession.name, style: const TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          // TOMBOL EDIT
          IconButton(
            icon: Icon(Icons.edit, color: colorScheme.secondary),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => AddSessionPage(sessionToEdit: currentSession)),
              );
            },
          ),
          // TOMBOL DELETE
          IconButton(
            icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
            onPressed: () => _showDeleteDialog(context, currentSession),
          ),
        ],
      ),
      body: Stack(
        children: [
          ListView.builder(
            padding: const EdgeInsets.only(left: 16, right: 16, top: 16, bottom: 100),
            itemCount: currentSession.exercises.length,
            itemBuilder: (context, index) {
              final exercise = currentSession.exercises[index];
              return Card(
                color: colorScheme.surface,
                margin: const EdgeInsets.only(bottom: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                elevation: 4,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(exercise.name, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: colorScheme.primary)),
                      const SizedBox(height: 16),
                      Row(
                        children: const [
                          Expanded(flex: 1, child: Text('Set', style: TextStyle(color: Colors.white54, fontWeight: FontWeight.bold))),
                          Expanded(flex: 2, child: Text('Beban', textAlign: TextAlign.center, style: TextStyle(color: Colors.white54, fontWeight: FontWeight.bold))),
                          Expanded(flex: 2, child: Text('Repetisi', textAlign: TextAlign.right, style: TextStyle(color: Colors.white54, fontWeight: FontWeight.bold))),
                        ],
                      ),
                      const Divider(color: Colors.white24),
                      // <-- Menghapus .toList() di bawah ini
                      ...exercise.sets.asMap().entries.map((entry) {
                        int setIndex = entry.key + 1;
                        var setDetail = entry.value;
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 6.0),
                          child: Row(
                            children: [
                              Expanded(flex: 1, child: Text('$setIndex', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16))),
                              Expanded(flex: 2, child: Text('${setDetail.weight} kg', textAlign: TextAlign.center, style: const TextStyle(fontSize: 16))),
                              Expanded(flex: 2, child: Text('${setDetail.reps}', textAlign: TextAlign.right, style: const TextStyle(fontSize: 16))),
                            ],
                          ),
                        );
                      }), // <-- .toList() dihapus di sini
                    ],
                  ),
                ),
              );
            },
          ),
          
          // Stopwatch mengambang
          Positioned(
            bottom: 24, left: 24, right: 24,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              decoration: BoxDecoration(
                color: colorScheme.surface.withValues(alpha: 0.95), // <-- Diganti dengan withValues
                borderRadius: BorderRadius.circular(30),
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.5), blurRadius: 10, offset: const Offset(0, 5))], // <-- Diganti dengan withValues
                border: Border.all(color: colorScheme.secondary.withValues(alpha: 0.3)), // <-- Diganti dengan withValues
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(Icons.timer_outlined, color: colorScheme.secondary),
                      const SizedBox(width: 12),
                      Text(_formattedTime, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, letterSpacing: 2)),
                    ],
                  ),
                  Row(
                    children: [
                      IconButton(
                        icon: Icon(_isRunning ? Icons.pause_circle_filled : Icons.play_circle_fill),
                        color: colorScheme.primary,
                        iconSize: 36,
                        onPressed: _toggleTimer,
                      ),
                      IconButton(icon: const Icon(Icons.refresh), color: Colors.white54, onPressed: _resetTimer),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}