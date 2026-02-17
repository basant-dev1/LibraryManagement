class User {
  final String name;
  final String email;
  final String role;

  User({required this.name, required this.email, required this.role});

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      name: json['user']['name'] ?? '',
      email: json['user']['email'] ?? '',
      role: json['user']['role'] ?? '',
    );
  }
}
