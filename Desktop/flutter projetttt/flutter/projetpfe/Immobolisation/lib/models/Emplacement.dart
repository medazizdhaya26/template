class Emplacement {
  final int id;
  final String name;

  Emplacement({required this.id, required this.name});

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
    };
  }

  factory Emplacement.fromMap(Map<String, dynamic> map) {
    return Emplacement(
      id: map['id'],
      name: map['name'],
    );
  }
}
