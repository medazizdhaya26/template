class Admin {
  final int id;
  final String username;
  final String password;
  final String role;

  Admin({
    required this.id,
    required this.username,
    required this.password,
    required this.role,
  });

  // Constructeur par défaut pour éviter les erreurs d'instanciation
  factory Admin.empty() {
    return Admin(id: 0, username: '', password: '', role: '');
  }

  // A method to create an Admin object from a map
  factory Admin.fromMap(Map<String, dynamic> map) {
    return Admin(
      id: map['id'] ?? 0,
      username: map['username'] ?? '',
      password: map['password'] ?? '',
      role: map['role'] ?? '',
    );
  }

  // Convert Admin object to a map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'username': username,
      'password': password,
      'role': role,
    };
  }
}
