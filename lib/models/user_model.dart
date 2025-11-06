class User {
  final int id;
  final String email;
  final String role; // 'ARTIST', 'COMPANY', 'ADMIN'
  final bool isEnabled;
  final bool isEmailVerified;
  final String? name;

  User({
    required this.id,
    required this.email,
    required this.role,
    required this.isEnabled,
    required this.isEmailVerified,
    this.name,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] ?? 0,
      email: json['email'] ?? '',
      role: json['role'] ?? '',
      isEnabled: json['isEnabled'] ?? json['enabled'] ?? false,
      isEmailVerified: json['isEmailVerified'] ?? json['emailVerified'] ?? false,
      name: json['name'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'role': role,
      'isEnabled': isEnabled,
      'isEmailVerified': isEmailVerified,
      'name': name,
    };
  }
}

