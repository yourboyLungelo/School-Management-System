import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../providers/auth_provider.dart';
import '../../../core/models/user_role.dart';


class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _idController = TextEditingController();
  final _passController = TextEditingController();

  UserRole _selectedRole = UserRole.student;

  void _handleLogin() async {
    // Current AuthProvider expects (id, password) only.
    // We store the selected role locally; once PostgreSQL auth is wired,
    // you can pass role to the provider.
    final success = await ref.read(authProvider.notifier).login(
      _idController.text,
      _passController.text,
    );
    if (!success) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Invalid Credentials. Try ID: 2024001, Pass: password (role=$_selectedRole)',
          ),
        ),
      );
    }
  }


  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 40),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(LucideIcons.shieldCheck, color: Colors.blue, size: 32),
              ),
              const SizedBox(height: 24),
              const Text(
                "Welcome Back",
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
              ),
              const Text(
                "Secure Student Access Portal",
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 48),

              // Role switcher (Student/Lecturer/Admin)
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  ChoiceChip(
                    label: const Text('Student'),
                    selected: _selectedRole == UserRole.student,
                    onSelected: (v) => setState(() => _selectedRole = UserRole.student),
                  ),
                  ChoiceChip(
                    label: const Text('Lecturer'),
                    selected: _selectedRole == UserRole.lecturer,
                    onSelected: (v) => setState(() => _selectedRole = UserRole.lecturer),
                  ),
                  ChoiceChip(
                    label: const Text('Admin'),
                    selected: _selectedRole == UserRole.admin,
                    onSelected: (v) => setState(() => _selectedRole = UserRole.admin),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              TextField(
                controller: _idController,
                decoration: InputDecoration(
                  labelText: _selectedRole == UserRole.student
                      ? 'Student ID'
                      : (_selectedRole == UserRole.lecturer ? 'Lecturer ID' : 'Admin ID'),
                  prefixIcon: const Icon(LucideIcons.user),
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _passController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Password',
                  prefixIcon: Icon(LucideIcons.lock),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: authState.isLoading ? null : _handleLogin,
                child: authState.isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text('LOGIN'),
              ),

              const Spacer(),
              const Center(
                child: Text(
                  "Secured by CampusGuard Biometrics",
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
