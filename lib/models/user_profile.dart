import 'package:hive/hive.dart';
part 'user_profile.g.dart';

@HiveType(typeId: 10)
class UserProfile {
  @HiveField(0)
  String username;

  @HiveField(1)
  String password;

  @HiveField(2)
  String name;

  @HiveField(3)
  String? profileImagePath;

  @HiveField(4)
  bool isDarkMode; // Menyimpan preferensi tema user

  UserProfile({
    required this.username,
    required this.password,
    required this.name,
    this.profileImagePath,
    this.isDarkMode = true,
  });
}