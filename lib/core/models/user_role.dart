enum UserRole {
  student,
  lecturer,
  admin
}

class UserProfile {
  final String id;
  final String name;
  final String email;
  final UserRole role;

  UserProfile({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
  });
}
