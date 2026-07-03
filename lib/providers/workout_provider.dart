import 'package:flutter/foundation.dart';
import 'package:hive/hive.dart';
import '../models/workout_session.dart';

class WorkoutProvider with ChangeNotifier {
  List<WorkoutSession> _sessions = [];
  final String _boxName = 'workout_box';

  List<WorkoutSession> get sessions => _sessions;

  Future<void> initHive() async {
    var box = await Hive.openBox<WorkoutSession>(_boxName);
    _sessions = box.values.toList();
    notifyListeners();
  }

  Future<void> addSession(WorkoutSession session) async {
    var box = Hive.box<WorkoutSession>(_boxName);
    await box.put(session.id, session);
    _sessions.add(session);
    notifyListeners();
  }

  Future<void> deleteSession(String id) async {
    var box = Hive.box<WorkoutSession>(_boxName);
    await box.delete(id);
    _sessions.removeWhere((session) => session.id == id);
    notifyListeners();
  }

  Future<void> deleteMultipleSessions(List<String> ids) async {
    var box = Hive.box<WorkoutSession>(_boxName);
    await box.deleteAll(ids);
    _sessions.removeWhere((session) => ids.contains(session.id));
    notifyListeners();
  }

  Future<void> updateSession(WorkoutSession updatedSession) async {
    var box = Hive.box<WorkoutSession>(_boxName);
    await box.put(updatedSession.id, updatedSession); // Menimpa data lama dengan ID yang sama
    
    int index = _sessions.indexWhere((session) => session.id == updatedSession.id);
    if (index != -1) {
      _sessions[index] = updatedSession;
      notifyListeners();
    }
  }
}