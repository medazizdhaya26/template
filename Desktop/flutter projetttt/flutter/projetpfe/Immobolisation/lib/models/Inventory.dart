class Inventory {
  final int id;
  final DateTime date;

  Inventory({required this.id, required this.date});

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'date': date,
    };
  }

  factory Inventory.fromMap(Map<String, dynamic> map) {
    return Inventory(id: map['id'], date: map['date']);
  }
}
