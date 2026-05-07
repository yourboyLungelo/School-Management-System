import 'package:flutter/material.dart';

class UserManagementScreen extends StatefulWidget {
  const UserManagementScreen({super.key});

  @override
  State<UserManagementScreen> createState() => _UserManagementScreenState();
}

class _UserManagementScreenState extends State<UserManagementScreen> {
  final List<Map<String, String>> _users = [
    {"id": "101", "name": "Alice Johnson", "role": "Student", "status": "Active"},
    {"id": "102", "name": "Dr. Bob Miller", "role": "Lecturer", "status": "Active"},
    {"id": "103", "name": "Charlie Davis", "role": "Student", "status": "Suspended"},
    {"id": "104", "name": "Eve Wilson", "role": "Admin", "status": "Active"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        itemCount: _users.length,
        itemBuilder: (context, index) {
          final user = _users[index];
          return ListTile(
            leading: CircleAvatar(child: Text(user['name']![0])),
            title: Text(user['name']!),
            subtitle: Text("${user['role']} • ID: ${user['id']}"),
            trailing: Chip(
              label: Text(user['status']!),
              backgroundColor: user['status'] == 'Active' ? Colors.green.shade100 : Colors.red.shade100,
            ),
            onTap: () => _showUserOptions(user),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.person_add),
      ),
    );
  }

  void _showUserOptions(Map<String, String> user) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: const Icon(Icons.edit),
            title: const Text("Edit User Details"),
            onTap: () => Navigator.pop(context),
          ),
          ListTile(
            leading: const Icon(Icons.lock_outline),
            title: const Text("Reset Password"),
            onTap: () => Navigator.pop(context),
          ),
          ListTile(
            leading: const Icon(Icons.delete, color: Colors.red),
            title: const Text("Delete Account", style: TextStyle(color: Colors.red)),
            onTap: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }
}
