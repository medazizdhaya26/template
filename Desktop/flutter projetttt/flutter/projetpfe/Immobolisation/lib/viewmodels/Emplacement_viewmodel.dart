import 'package:flutter/material.dart';
import 'package:tetwithchat/models/Emplacement.dart';

class EmplacementViewmodel extends  ChangeNotifier {
  List<Emplacement> Emplacements=[
    Emplacement(id: 1, name: 'emplacement1'),
    Emplacement(id: 2, name: 'emplacement2'),
    Emplacement(id: 3, name: 'emplacement3'),
  ];

  void EmplacementAdd(Emplacement emplacement){
    Emplacements.add(emplacement);
    notifyListeners();
  }
  void EmplacementRemove(int id){
    Emplacements.removeWhere((emplacement) => emplacement.id == id);
    notifyListeners();
  }


  
}