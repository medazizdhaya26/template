import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tetwithchat/models/Immobilisation.dart';
import 'package:tetwithchat/viewmodels/ImmobilisationViewModel.dart';

class ImmobilisationDetailScreen extends StatelessWidget {
  final int immobilisationId; // ID de l'immobilisation à afficher

  ImmobilisationDetailScreen({required this.immobilisationId});

  @override
  Widget build(BuildContext context) {
    // Récupérer l'immobilisation spécifique à partir du ViewModel
    final immobilisation = Provider.of<ImmobilisationViewModel>(context)
        .immobilisations
        .firstWhere((immob) => immob.id == immobilisationId);

    return Scaffold(
      appBar: AppBar(
        title: Text(immobilisation.name),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Affichage de l'image de l'immobilisation
            Center(
              child: Image.asset(
                immobilisation.image, // Image associée à l'immobilisation
                width: double.infinity,
                height: 200,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(height: 40),
            
            // Affichage du nom de l'immobilisation
            Text(
              immobilisation.name,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            
            // Affichage de la description de l'immobilisation
            Text(
              'Description : ${immobilisation.description }' ,
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 20),
            
            // Affichage de la localisation de l'immobilisation
            Text(
              'Location : ${immobilisation.location}',
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 20),
            Text('Categorie : '          '' ,style: TextStyle(fontSize: 16),),

            SizedBox(height: 20),

            Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.red, ),
                onPressed: (){
               
              }  , child: Text('Anomalie' , style: TextStyle(color: Colors.white),)
            )
            )
          ],
        ),
      ),
    );
  }
}
