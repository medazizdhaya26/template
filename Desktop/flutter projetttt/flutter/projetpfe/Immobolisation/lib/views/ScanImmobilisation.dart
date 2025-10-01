import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:provider/provider.dart';
import 'package:tetwithchat/models/Operator.dart';
import 'package:tetwithchat/viewmodels/ImmobilisationViewModel.dart';
import 'package:tetwithchat/views/ImmobilisationDetailScreen.dart';
import 'package:tetwithchat/views/finalvalidation.dart';
import 'package:tetwithchat/views/operateurScreen.dart';
import 'package:tetwithchat/widgets/CustomButton.dart'; // Importer OperatorScreen

class Scanimmobilisation extends StatefulWidget {
  final Operator operator; // Ajouter le paramètre operator

  const Scanimmobilisation(
      {super.key, required this.operator}); // Ajouter un constructeur

  @override
  State<Scanimmobilisation> createState() => _ScanimmobilisationState();
}

class _ScanimmobilisationState extends State<Scanimmobilisation> {
  String scannedResult = 'no Qr code Scanned yet';

  MobileScannerController controller = MobileScannerController(
    facing: CameraFacing.back,
    torchEnabled: false,
    detectionSpeed: DetectionSpeed.noDuplicates,
  );

  void onScan(BarcodeCapture barcodeCapture) {
    if (barcodeCapture.barcodes.isNotEmpty) {
      String value = barcodeCapture.barcodes.first.rawValue ?? 'unknown';
      setState(() {
        scannedResult = value;
      });
    }
  }

  void _showValidationMessage() {
    // Affichage du SnackBar avec le message "Valider"
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Colors.green[100],
        content: Center(
            child: Text('Valider', style: TextStyle(color: Colors.black))),
        duration: Duration(seconds: 2), // Durée d'affichage du message
      ),
    );
  }

  //  Move this function inside the class
  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Annuler Scan'),
          content: Text('Êtes-vous sûr de vouloir vous Annuler Scan ?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('Annuler'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text('Oui', style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }

  void _resetScanner() {
    // Réinitialiser la caméra en la redémarrant
    controller.stop();
    Future.delayed(Duration(seconds: 1), () {
      controller.start();
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final immobilisationViewModel =
        Provider.of<ImmobilisationViewModel>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text('Scanner Immobilisation'),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: 20,),
          SizedBox(
            height: 300,
            width: 300,
            child: MobileScanner(
              controller: controller,
              onDetect: onScan,
            ),
          ),
          Expanded(child: Text('test')),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton.icon(
                style:
                    ElevatedButton.styleFrom(backgroundColor: Colors.blue[200]),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) =>
                            ImmobilisationDetailScreen(immobilisationId: 1)),
                  );
                },
                icon: Icon(Icons.info),
                label: Text('details'),
              ),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green[200]),
                onPressed: () {
                  _showValidationMessage(); // Afficher le message "Valider"
                  _resetScanner(); // Réinitialiser la caméra du scanner
                },
                icon:Icon(Icons.check),
                label:Text('valide') ,
              ),
            ],
          ),
          SizedBox(height: 20,),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.yellow),
            onPressed: () {
              // Passer l'opérateur à l'écran OperatorScreen
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      Finalvalidation(operator: widget.operator),
                ),
              );
            },
            icon: Icon(Icons.save), // Add the save icon here
            label: Text('Terminer'), // The text label for the button
          )
        ],
      ),
      bottomNavigationBar: BottomAppBar(
        child: SizedBox(
          child: CustomButton(
            text: 'Annuler',
            color: Colors.red,
            onPressed: () {
              _showLogoutDialog(context);
            },
          ),
        ),
      ),
    );
  }
}
