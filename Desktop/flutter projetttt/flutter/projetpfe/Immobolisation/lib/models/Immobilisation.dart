class Immobilisation {
  final int id;
  final String name;
  final String description;
  final String location;
  final String image; // Nouveau champ pour l'image

  Immobilisation({
    required this.id,
    required this.name,
    required this.description,
    required this.location,
    required this.image, // Ajouter l'image dans le constructeur
  });

  // Convertir une immobilisation en map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'localisation': location,
      'image': image, // Ajouter l'image dans la map
    };
  }

  // Créer une immobilisation à partir d'une map
  factory Immobilisation.fromMap(Map<String, dynamic> map) {
    return Immobilisation(
      id: map['id'],
      name: map['name'],
      description: map['description'],
      location: map['localisation'],
      image: map['image'], // Récupérer l'image de la map
    );
  }
}
