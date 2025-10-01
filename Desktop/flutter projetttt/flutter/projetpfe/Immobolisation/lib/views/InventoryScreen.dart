import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tetwithchat/models/Inventory.dart';
import 'package:tetwithchat/viewmodels/Inventory_viewmodel.dart';

class Inventoryscreen extends StatelessWidget {
  const Inventoryscreen({super.key});

  @override
  Widget build(BuildContext context) {
    final inventoryScreen = Provider.of<InventoryViewmodel>(context);
    return Scaffold();
  }
}