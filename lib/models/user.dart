enum UserRole { student, teacher, admin }

UserRole userRoleFromString(String value) {
  return UserRole.values.firstWhere(
    (r) => r.name == value,
    orElse: () => UserRole.student,
  );
}

/// Not an Isar collection: the user profile is small, always re-fetched on
/// login, and lives alongside the JWT in secure storage rather than the
/// (unencrypted) Isar database.
class User {
  final String id;
  final String name;
  final String email;
  final UserRole role;
  final String? level;
  final String? schoolName;

  const User({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    this.level,
    this.schoolName,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'].toString(),
      name: json['name'] as String,
      email: json['email'] as String,
      role: userRoleFromString(json['role'] as String? ?? 'student'),
      level: json['level'] as String?,
      schoolName: json['school_name'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'email': email,
    'role': role.name,
    'level': level,
    'school_name': schoolName,
  };
}
