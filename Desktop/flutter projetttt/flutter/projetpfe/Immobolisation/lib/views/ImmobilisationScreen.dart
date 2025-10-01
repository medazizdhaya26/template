import 'package:provider/provider.dart';
import 'package:tetwithchat/models/Immobilisation.dart';
import 'package:flutter/material.dart';
import 'package:tetwithchat/viewmodels/ImmobilisationViewModel.dart';

class ImmobilisationScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final immobilisationViewModel = Provider.of<ImmobilisationViewModel>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('Immobilisations'),
        actions: [
          IconButton(
            icon: Icon(Icons.add),
            onPressed: () {
              // Affiche un formulaire pour ajouter une immobilisation
              _showAddImmobilisationDialog(context);
            },
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: immobilisationViewModel.immobilisations.length,
        itemBuilder: (context, index) {
          final immobilisation = immobilisationViewModel.immobilisations[index];
          return ListTile(
            title: Text(immobilisation.name),
            subtitle: Text(immobilisation.location),
            trailing: IconButton(
              icon: Icon(Icons.delete),
              onPressed: () {
                immobilisationViewModel.removeImmobilisation(immobilisation.id);
              },
            ),
            onTap: () {
              // Appeler cette fonction pour afficher les détails de l'immobilisation
              _showImmobilisationDetailsDialog(context, immobilisation);
            },
          );
        },
      ),
    );
  }

  // Formulaire pour ajouter une immobilisation
  void _showAddImmobilisationDialog(BuildContext context) {
    final nameController = TextEditingController();
    final descriptionController = TextEditingController();
    final locationController = TextEditingController();
    final immobilisationViewModel = Provider.of<ImmobilisationViewModel>(context, listen: false);

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Ajouter Immobilisation'),
          content: Column(
            children: [
              TextField(
                controller: nameController,
                decoration: InputDecoration(labelText: 'Nom'),
              ),
              TextField(
                controller: descriptionController,
                decoration: InputDecoration(labelText: 'Description'),
              ),
              TextField(
                controller: locationController,
                decoration: InputDecoration(labelText: 'Emplacement'),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                int newId = immobilisationViewModel.immobilisations.isEmpty
                    ? 1
                    : immobilisationViewModel.immobilisations
                        .map((e) => e.id)
                        .reduce((value, element) => value > element ? value : element) + 1;

                final immobilisation = Immobilisation(
                  id: newId, // Utilisation d'un ID unique basé sur l'ID le plus élevé
                  name: nameController.text,
                  description: descriptionController.text,
                  location: locationController.text,
                  image: 'assets/ecran.jpeg', // Ajout d'une image par défaut
                );
                immobilisationViewModel.addImmobilisation(immobilisation);
                Navigator.pop(context);
              },
              child: Text('Ajouter'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Annuler'),
            ),
          ],
        );
      },
    );
  }

  // Afficher les détails d'une immobilisation
  void _showImmobilisationDetailsDialog(BuildContext context, Immobilisation immobilisation) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(immobilisation.name),
          content: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Description: ${immobilisation.description}'),
              Text('Emplacement: ${immobilisation.location}'),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Fermer'),
            ),
          ],
        );
      },
    );
  }
}
