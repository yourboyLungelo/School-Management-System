import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../auth/providers/auth_provider.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authProvider).user;

    return Scaffold(
      appBar: AppBar(title: const Text("Profile Settings")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundColor: Colors.blue,
              child: Icon(LucideIcons.user, size: 50, color: Colors.white),
            ),
            const SizedBox(height: 16),
            Text(user?['name'] ?? 'Student Name', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            Text("ID: ${user?['id'] ?? '---'}", style: const TextStyle(color: Colors.grey)),
            const SizedBox(height: 32),
            _buildProfileItem(LucideIcons.bell, "Notifications"),
            _buildProfileItem(LucideIcons.shield, "Security Settings"),
            _buildProfileItem(LucideIcons.helpCircle, "Support"),
            const Divider(height: 40),
            ListTile(
              leading: const Icon(LucideIcons.logOut, color: Colors.red),
              title: const Text("Logout", style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
              onTap: () => ref.read(authProvider.notifier).logout(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileItem(IconData icon, String title) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      trailing: const Icon(LucideIcons.chevronRight, size: 18),
      onTap: () {},
    );
  }
}
