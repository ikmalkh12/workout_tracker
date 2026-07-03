import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:image_picker/image_picker.dart';
import '../providers/auth_provider.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  // Fungsi untuk memanggil galeri dan memilih foto
  Future<void> _pickImage(BuildContext context, AuthProvider authProvider) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      authProvider.updateProfile(imagePath: pickedFile.path);
    }
  }

  // Dialog untuk mengedit Nama & Password
  void _showEditProfileDialog(BuildContext context, AuthProvider authProvider) {
    final nameController = TextEditingController(text: authProvider.currentUser?.name);
    final passwordController = TextEditingController();
    final colorScheme = Theme.of(context).colorScheme;

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: colorScheme.surface,
        title: const Text('Edit Profil', style: TextStyle(fontWeight: FontWeight.bold)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(labelText: 'Nama Lengkap', border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: InputDecoration(labelText: 'Password Baru (Kosongkan jika tidak diganti)', border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text('Batal', style: TextStyle(color: colorScheme.onSurface.withValues(alpha: 0.6)))),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: colorScheme.primary, foregroundColor: colorScheme.surface),
            onPressed: () {
              authProvider.updateProfile(
                name: nameController.text,
                password: passwordController.text,
              );
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Profil berhasil diperbarui'), backgroundColor: Colors.green));
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final authProvider = context.watch<AuthProvider>();
    final user = authProvider.currentUser;

    if (user == null) return const SizedBox.shrink(); // Keamanan jika belum ada data

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        title: const Text('Pengaturan', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          // SEGMEN FOTO PROFIL
          Center(
            child: Stack(
              alignment: Alignment.bottomRight,
              children: [
                GestureDetector(
                  onTap: () => _pickImage(context, authProvider),
                  child: CircleAvatar(
                    radius: 60,
                    backgroundColor: colorScheme.primary.withValues(alpha: 0.1),
                    backgroundImage: user.profileImagePath != null ? FileImage(File(user.profileImagePath!)) : null,
                    child: user.profileImagePath == null ? Icon(Icons.person, size: 60, color: colorScheme.primary) : null,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(color: colorScheme.primary, shape: BoxShape.circle, border: Border.all(color: colorScheme.surface, width: 3)),
                  child: Icon(Icons.camera_alt, color: colorScheme.surface, size: 20),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Center(
            child: Column(
              children: [
                Text(user.name, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: colorScheme.onSurface)),
                Text('@${user.username}', style: TextStyle(fontSize: 16, color: colorScheme.onSurface.withValues(alpha: 0.5))),
              ],
            ),
          ),
          const SizedBox(height: 40),

          // SEGMEN MENU PENGATURAN
          const Text('Akun', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.grey)),
          const SizedBox(height: 8),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: colorScheme.onSurface.withValues(alpha: 0.05), borderRadius: BorderRadius.circular(8)), child: Icon(Icons.edit, color: colorScheme.primary)),
            title: const Text('Edit Profil & Password', style: TextStyle(fontWeight: FontWeight.bold)),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => _showEditProfileDialog(context, authProvider),
          ),
          
          const SizedBox(height: 24),
          const Text('Tampilan', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.grey)),
          const SizedBox(height: 8),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: colorScheme.onSurface.withValues(alpha: 0.05), borderRadius: BorderRadius.circular(8)), child: Icon(Icons.dark_mode, color: colorScheme.primary)),
            title: const Text('Tema Gelap (Dark Mode)', style: TextStyle(fontWeight: FontWeight.bold)),
            trailing: Switch(
              value: authProvider.isDarkMode,
              activeThumbColor: colorScheme.primary,
              onChanged: (value) => authProvider.toggleTheme(),
            ),
          ),

          const SizedBox(height: 40),
          // SEGMEN LOGOUT
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () {
                // Konfirmasi Logout
                showDialog(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    backgroundColor: colorScheme.surface,
                    title: const Text('Logout?'),
                    content: const Text('Sesi kamu akan diakhiri.'),
                    actions: [
                      TextButton(onPressed: () => Navigator.pop(ctx), child: Text('Batal', style: TextStyle(color: colorScheme.primary))),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
                        onPressed: () {
                          Navigator.pop(ctx); // Tutup dialog
                          authProvider.logout(); // Panggil fungsi logout
                        },
                        child: const Text('Logout', style: TextStyle(color: Colors.white)),
                      ),
                    ],
                  ),
                );
              },
              icon: const Icon(Icons.logout, color: Colors.redAccent),
              label: const Text('Logout', style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold)),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                side: const BorderSide(color: Colors.redAccent),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}