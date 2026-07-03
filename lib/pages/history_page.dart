import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/workout_provider.dart';
import '../utils/date_formatter.dart';
import 'session_detail_page.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  final Set<String> _selectedIds = {};

  bool get _isSelectionMode => _selectedIds.isNotEmpty;

  void _toggleSelection(String id) {
    setState(() {
      if (_selectedIds.contains(id)) {
        _selectedIds.remove(id);
      } else {
        _selectedIds.add(id);
      }
    });
  }

  void _clearSelection() {
    setState(() {
      _selectedIds.clear();
    });
  }

  void _deleteSelected() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: Theme.of(context).colorScheme.surface,
        title: const Text('Hapus Massal?'),
        content: Text('Hapus ${_selectedIds.length} sesi latihan secara permanen?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text('Batal', style: TextStyle(color: Theme.of(context).colorScheme.secondary))),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
            onPressed: () {
              context.read<WorkoutProvider>().deleteMultipleSessions(_selectedIds.toList());
              _clearSelection();
              Navigator.pop(ctx);
            },
            child: const Text('Hapus', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface, 
      appBar: AppBar(
        title: Text(_isSelectionMode ? '${_selectedIds.length} Dipilih' : 'Riwayat Latihan', style: const TextStyle(fontWeight: FontWeight.bold)),
        elevation: 0,
        backgroundColor: _isSelectionMode ? colorScheme.surface : Colors.transparent,
        leading: _isSelectionMode ? IconButton(icon: const Icon(Icons.close), onPressed: _clearSelection) : null,
        actions: [
          if (_isSelectionMode)
            IconButton(icon: const Icon(Icons.delete_outline, color: Colors.redAccent), onPressed: _deleteSelected),
        ],
      ),
      body: Consumer<WorkoutProvider>(
        builder: (context, workoutProvider, child) {
          if (workoutProvider.sessions.isEmpty) {
            return Center(child: Text('Belum ada riwayat latihan.', style: TextStyle(color: Colors.white.withValues(alpha: 0.6))));
          }
          
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: workoutProvider.sessions.length,
            itemBuilder: (context, index) {
              final session = workoutProvider.sessions[index];
              final isSelected = _selectedIds.contains(session.id);

              return Dismissible(
                key: Key(session.id),
                direction: _isSelectionMode ? DismissDirection.none : DismissDirection.endToStart,
                confirmDismiss: (direction) async {
                  return await showDialog(
                    context: context,
                    builder: (ctx) => AlertDialog(
                      backgroundColor: colorScheme.surface,
                      title: const Text('Hapus Sesi?'),
                      content: Text('Sesi ${session.name} akan dihapus permanen.'),
                      actions: [
                        TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text('Batal', style: TextStyle(color: colorScheme.secondary))),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
                          onPressed: () => Navigator.pop(ctx, true),
                          child: const Text('Hapus', style: TextStyle(color: Colors.white)),
                        ),
                      ],
                    ),
                  );
                },
                onDismissed: (direction) {
                  context.read<WorkoutProvider>().deleteSession(session.id);
                },
                background: Container(
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.only(right: 20),
                  margin: const EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(color: Colors.redAccent.withValues(alpha: 0.8), borderRadius: BorderRadius.circular(20)),
                  child: const Icon(Icons.delete_sweep, color: Colors.white, size: 32),
                ),
                child: GestureDetector(
                  onLongPress: () => _toggleSelection(session.id),
                  onTap: () {
                    if (_isSelectionMode) {
                      _toggleSelection(session.id);
                    } else {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => SessionDetailPage(session: session)));
                    }
                  },
                  child: Card(
                    elevation: 0,
                    margin: const EdgeInsets.only(bottom: 16),
                    color: isSelected ? colorScheme.secondary.withValues(alpha: 0.1) : Colors.white.withValues(alpha: 0.03),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                      side: BorderSide(color: isSelected ? colorScheme.secondary : Colors.white.withValues(alpha: 0.05)),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          Container(
                            height: 60,
                            width: 60,
                            decoration: BoxDecoration(color: colorScheme.primary.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(16)),
                            child: Icon(Icons.fitness_center, color: colorScheme.primary, size: 30),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(session.name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    Icon(Icons.calendar_today, size: 14, color: colorScheme.secondary),
                                    const SizedBox(width: 6),
                                    Text(getIndoDate(session.date), style: const TextStyle(color: Colors.white70, fontSize: 13)),
                                    const SizedBox(width: 12),
                                    const Icon(Icons.local_fire_department, size: 14, color: Colors.orangeAccent),
                                    const SizedBox(width: 4),
                                    Text('${session.caloriesBurned} Kkal', style: const TextStyle(color: Colors.white70, fontSize: 13)),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                  decoration: BoxDecoration(color: colorScheme.secondary.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(8)),
                                  child: Text('${session.exercises.length} Gerakan', style: TextStyle(color: colorScheme.secondary, fontSize: 12, fontWeight: FontWeight.bold)),
                                ),
                              ],
                            ),
                          ),
                          if (_isSelectionMode)
                            Icon(isSelected ? Icons.check_circle : Icons.radio_button_unchecked, color: isSelected ? colorScheme.secondary : Colors.white.withValues(alpha: 0.3)),
                        ],
                      ),
                    ),
                  ),
                ),
              ); // Akhir dari Return Dismissible
            }, // Akhir dari itemBuilder
          ); // Akhir dari return ListView.builder
        }, // Akhir dari builder Consumer
      ), // Akhir dari Consumer
    ); // Akhir dari return Scaffold
  } // Akhir dari fungsi build
} // Akhir dari class