import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/models/user_role.dart';

final authProvider = ChangeNotifierProvider<AuthProvider>((ref) => AuthProvider());

class AuthProvider extends ChangeNotifier {
  UserProfile? _currentUser;

  // For compatibility with existing UI that expects a map-like user.
  Map<String, dynamic>? get user {
    final u = _currentUser;
    if (u == null) return null;
    return {
      'id': u.id,
      'name': u.name,
      'email': u.email,
      'role': u.role.name,
    };
  }

  bool _isLoading = false;



  UserProfile? get currentUser => _currentUser;
  bool get isLoading => _isLoading;


  bool get isAuthenticated => _currentUser != null;

  // Mock Login Method (used by current UI)
  // TODO: Replace this with PostgreSQL-backed authentication.
  Future<bool> login(String id, String password) async {
    _isLoading = true;
    notifyListeners();

    // Minimal compatibility with existing app behavior:
    // Accept the previously mocked credentials.
    await Future.delayed(const Duration(milliseconds: 600));

    if (id == '2024001' && password == 'password') {
      const role = UserRole.student;
      _currentUser = UserProfile(
        id: id,
        name: 'Alex Johnson',
        email: '$id@campus.edu',
        role: role,
      );
      _isLoading = false;
      notifyListeners();
      return true;
    }

    // Mock Lecturer login
    if (id == 'LCTR-1001' && password == 'password') {
      const role = UserRole.lecturer;
      _currentUser = UserProfile(
        id: id,
        name: 'Dr. Grace Kim',
        email: 'grace.kim@campus.edu',
        role: role,
      );
      _isLoading = false;
      notifyListeners();
      return true;
    }

    // Mock Admin login
    if (id == 'ADM-2001' && password == 'password') {
      const role = UserRole.admin;
      _currentUser = UserProfile(
        id: id,
        name: 'Campus Admin',
        email: 'admin@campus.edu',
        role: role,
      );
      _isLoading = false;
      notifyListeners();
      return true;
    }

    // Invalid credentials
    _currentUser = null;
    _isLoading = false;
    notifyListeners();
    return false;
  }


  void logout() {
    _currentUser = null;
    notifyListeners();
  }
}
