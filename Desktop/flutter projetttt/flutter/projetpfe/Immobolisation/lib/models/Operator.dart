class Operator {
  final int id;
  final String username;
  final String password;
  final String role;
  final String assignedLocation;

  Operator(
      {required this.id,
      required this.username,
      required this.password,
      required this.role,
      required this.assignedLocation});
      
  // Convert Operator object to a map
  Map<String, dynamic> toMap() {
    return {
      'id':id,
      'username': username,
      'password': password,
      'role':role,
      'assignedLocation':assignedLocation,

    };
  }

  // A method to create an Operator object from a map
  factory Operator.fromMap(Map<String, dynamic> map) {
    return Operator(
      id: map['id'],
      username: map['username'],
      password: map['password'],
      role: map['role'],
      assignedLocation: map['assignedLocation'],
    );
  }


  
}
