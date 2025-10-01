class Location {
  final int id;
  final String name;
  final String description;
  final String? imageUrl;

  Location({
    required this.id,
    required this.name,
    required this.description,
    this.imageUrl,
  });

  factory Location.fromJson(Map<String, dynamic> json) {
    return Location(
      id: json['id'],
      name: json['name'],
      description: json['description'] ?? 'No description',
      imageUrl: json['imageUrl'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'description': description,
      'imageUrl': imageUrl,
    };
  }
}
