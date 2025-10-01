import 'package:flutter/material.dart';
import 'package:tetwithchat/models/Immobilisation.dart';

class ImmobilisationViewModel extends ChangeNotifier {
  // Liste des immobilisations avec image ajoutée
  List<Immobilisation> immobilisations = [
    Immobilisation(
      id: 1,
      name: 'Ecran',
      description: 'description',
      location: 'Bâtiment principal',
      image: 'assets/bien1.jpeg', // Chemin vers l'image
    ),
    Immobilisation(
      id: 2,
      name: 'Terrain B',
      description: 'Terrain pour expansion',
      location: 'Lyon',
      image: 'assets/bien1.jpeg', // Chemin vers l'image
    ),
    // Tu peux ajouter plus d'immobilisations ici
  ];

  // Ajouter une immobilisation
  void addImmobilisation(Immobilisation immobilisation) {
    immobilisations.add(immobilisation);
    notifyListeners();
  }

  // Supprimer une immobilisation par ID
  void removeImmobilisation(int id) {
    immobilisations.removeWhere((immobilisation) => immobilisation.id == id);
    notifyListeners();
  }
}
