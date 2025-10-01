import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tetwithchat/models/Operator.dart';
import 'package:tetwithchat/viewmodels/Emplacement_viewmodel.dart';
import 'package:tetwithchat/views/ScanBarcodeScreen.dart';
import 'package:tetwithchat/views/loginScreen.dart';

class OperatorScreen extends StatelessWidget {
  final Operator operator;

  OperatorScreen({required this.operator});

  @override
  Widget build(BuildContext context) {
    final emplacementViewmodel = Provider.of<EmplacementViewmodel>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('Welcome  ${operator.username}'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Avatar et nom de l'opérateur
            CircleAvatar(
              radius: 50,
              backgroundImage: AssetImage('assets/adminimage.jpg'),
            ),
            SizedBox(height: 10),
            Text(
              operator.username,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 30),

            // Card pour "Scan Emplacement"
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ScanQRCodeScreen(operator: operator,)),
                );
              },
              child: Card(
                elevation: 20,
                margin: EdgeInsets.symmetric(vertical: 10),
                child: Container(
                  height: 100,
                  child: Center(
                    child: ListTile(
                      leading: Icon(Icons.qr_code, size: 40, color: Colors.green),
                      title: Text('Scan Emplacement', style: TextStyle(fontSize: 25),),
                    ),
                  ),
                ),
              ),
            ),

            SizedBox(height: 40),

            // Title "Emplacement" Above the List
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Emplacement',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(height: 30),

            // Card with Shadow for List
            Expanded(
              child: Card(
                elevation: 10, // Shadow effect
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12), // Rounded corners
                ),
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: ListView.builder(
                    itemCount: emplacementViewmodel.Emplacements.length,
                    itemBuilder: (context, index) {
                      final emplacement = emplacementViewmodel.Emplacements[index];
                      return Card(
                        elevation: 5, // Small shadow on each item
                        margin: EdgeInsets.symmetric(vertical: 5),
                        child: ListTile(
                          title: Text(emplacement.name),
                          leading: Icon(Icons.location_on, color: Colors.blue), // Optional Icon
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),

            SizedBox(height: 20), // Espace avant le bouton

            // Bouton Déconnexion
            SizedBox(
              width: double.infinity, // Prend toute la largeur
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red, // Couleur rouge
                  padding: EdgeInsets.symmetric(vertical: 20), // Espacement
                ),
                onPressed: () => _showLogoutDialog(context), // Afficher la boîte de dialogue
                child: Text(
                  'Déconnexion',
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Afficher une boîte de dialogue avant la déconnexion
  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Déconnexion'),
          content: Text('Êtes-vous sûr de vouloir vous déconnecter ?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(), // Fermer le dialogue
              child: Text('Annuler'),
            ),
            TextButton(
              onPressed: () {
                // Fermer le dialogue
                Navigator.of(context).pop();

                // Aller à l'écran de connexion en supprimant tout l'historique
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => LoginScreen()),
                );
              },
              child: Text('Oui', style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }
}
