import 'package:flutter/material.dart';
import 'package:tetwithchat/models/Inventory.dart';


class InventoryViewmodel extends ChangeNotifier {
  List<Inventory> Inevtorys =[
    //Inventory(id: 1, date: date)
  ];

  void AddInvenotry(Inventory inventory ){
    Inevtorys.add(inventory);
    notifyListeners();
  }
  void RemoveInvetory(int id){
    Inevtorys.removeWhere(((e)=>e.id==id));
    notifyListeners();
  }
}