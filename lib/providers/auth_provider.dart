import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/user_profile.dart';

class AuthProvider extends ChangeNotifier {
  static const String _boxName = 'userBox';
  UserProfile? _currentUser;

  UserProfile? get currentUser => _currentUser;
  bool get isAuthenticated => _currentUser != null;
  bool get isDarkMode => _currentUser?.isDarkMode ?? true; // Default Dark Mode

  Future<void> initHive() async {
    if (!Hive.isBoxOpen(_boxName)) {
      await Hive.openBox<UserProfile>(_boxName);
    }
    var settingsBox = await Hive.openBox('settings');
    
    // Cek apakah ada sesi login yang tersimpan
    String? loggedInUser = settingsBox.get('loggedInUser');
    if (loggedInUser != null) {
      var box = Hive.box<UserProfile>(_boxName);
      _currentUser = box.get(loggedInUser);
    }
  }

  Future<String?> login(String username, String password) async {
    var box = Hive.box<UserProfile>(_boxName);
    var user = box.get(username);
    
    if (user == null) return "Username tidak ditemukan";
    if (user.password != password) return "Password salah";
    
    _currentUser = user;
    var settingsBox = Hive.box('settings');
    await settingsBox.put('loggedInUser', username); // Simpan sesi
    
    notifyListeners();
    return null; // Null berarti sukses tanpa error
  }

  Future<String?> signup(String name, String username, String password) async {
    var box = Hive.box<UserProfile>(_boxName);
    if (box.containsKey(username)) {
      return "Username sudah dipakai, coba yang lain.";
    }
    
    var newUser = UserProfile(username: username, password: password, name: name);
    await box.put(username, newUser);
    return null; // Sukses
  }

  void logout() async {
    _currentUser = null;
    var settingsBox = Hive.box('settings');
    await settingsBox.delete('loggedInUser'); // Hapus sesi
    notifyListeners();
  }

  void toggleTheme() async {
    if (_currentUser != null) {
      _currentUser!.isDarkMode = !_currentUser!.isDarkMode;
      var box = Hive.box<UserProfile>(_boxName);
      await box.put(_currentUser!.username, _currentUser!);
      notifyListeners();
    }
  }

  Future<void> updateProfile({String? name, String? password, String? imagePath}) async {
    if (_currentUser != null) {
      if (name != null && name.isNotEmpty) _currentUser!.name = name;
      if (password != null && password.isNotEmpty) _currentUser!.password = password;
      if (imagePath != null) _currentUser!.profileImagePath = imagePath;
      
      var box = Hive.box<UserProfile>(_boxName);
      await box.put(_currentUser!.username, _currentUser!);
      notifyListeners(); // Refresh UI seketika
    }
  }
}