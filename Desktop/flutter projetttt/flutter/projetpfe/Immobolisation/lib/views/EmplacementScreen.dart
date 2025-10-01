import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tetwithchat/models/Emplacement.dart';
import 'package:tetwithchat/viewmodels/Emplacement_viewmodel.dart';

class EmplacementScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final emplacementViewmodel = Provider.of<EmplacementViewmodel>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('Emplacements'),
        actions: [
          IconButton(
            icon: Icon(Icons.add),
            onPressed: () {
              _showAddEmplacementDialog(context);
            },
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: emplacementViewmodel.Emplacements.length,
        itemBuilder: (context, index) {
          final emplacement = emplacementViewmodel.Emplacements[index];
          return ListTile(
            title: Text(emplacement.name),
            trailing: IconButton(
              icon: Icon(Icons.delete),
              onPressed: () {
                emplacementViewmodel.EmplacementRemove(emplacement.id);
              },
            ),
            onTap: () {
              _showEmplacementDetailsDialog(context, emplacement);
            },
          );
        },
      ),
    );
  }

  // Dialog to add a new Emplacement
  void _showAddEmplacementDialog(BuildContext context) {
    final nameController = TextEditingController();
    final emplacementViewmodel = Provider.of<EmplacementViewmodel>(context, listen: false); // listen: false

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Ajouter Emplacement'),
          content: TextField(
            controller: nameController,
            decoration: InputDecoration(labelText: 'Nom'),
          ),
          actions: [
            TextButton(
              onPressed: () {
                int newId = emplacementViewmodel.Emplacements.isEmpty
                    ? 1 // Start from 1 if no existing Emplacements
                    : emplacementViewmodel.Emplacements
                        .map((e) => e.id)
                        .reduce((value, element) => value > element ? value : element) + 1; // Increment ID based on the highest

                final newEmplacement = Emplacement(
                  id: newId, // Correctly generate ID
                  name: nameController.text,
                );
                emplacementViewmodel.EmplacementAdd(newEmplacement);
                Navigator.of(context).pop();  // Close the dialog
              },
              child: Text('Ajouter'),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(),  // Close dialog without adding
              child: Text('Annuler'),
            ),
          ],
        );
      },
    );
  }

  // Dialog to show details of an Emplacement
  void _showEmplacementDetailsDialog(BuildContext context, Emplacement emplacement) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(emplacement.name),
          content: Text('ID: ${emplacement.id}'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('Fermer'),
            ),
          ],
        );
      },
    );
  }
}
