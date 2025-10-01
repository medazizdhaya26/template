import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:tetwithchat/models/Operator.dart';
import 'package:tetwithchat/views/ImmobilisationDetailScreen.dart';
import 'package:tetwithchat/views/ScanImmobilisation.dart';
import 'package:tetwithchat/widgets/CustomButton.dart';
import 'package:url_launcher/url_launcher.dart';

class ScanQRCodeScreen extends StatefulWidget {
final Operator operator;

  const ScanQRCodeScreen({super.key, required this.operator}); // Ajouter le paramètre operator

  @override
  _ScanQRCodeScreenState createState() => _ScanQRCodeScreenState();
}

class _ScanQRCodeScreenState extends State<ScanQRCodeScreen> {
  String scannedResult = 'No QR code scanned yet';

  MobileScannerController controller = MobileScannerController(
    facing: CameraFacing.back,
    torchEnabled: false,
    detectionSpeed: DetectionSpeed.noDuplicates,
  );

  void onScan(BarcodeCapture barcodeCapture) {
    if (barcodeCapture.barcodes.isNotEmpty) {
      String value = barcodeCapture.barcodes.first.rawValue ?? 'Unknown';

      setState(() {
        scannedResult = value;
      });
    }
  }

  void onResultTap() {
    if (scannedResult != 'No QR code scanned yet') {
      if (Uri.tryParse(scannedResult)?.hasScheme ?? false) {
        launchUrl(Uri.parse(scannedResult));
      } else {
        Clipboard.setData(ClipboardData(text: scannedResult));
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Copied to clipboard: $scannedResult')),
        );
      }
    }
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      appBar: AppBar(title: const Text('Scanner un emplacement ')),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            height: 300,
            width: 300,
            child: MobileScanner(
              controller: controller,
              onDetect: onScan,
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              controller.toggleTorch();
            },
            child: const Text('Flashlight'),
          ),
          
          Expanded(
            child: GestureDetector(
              onTap: onResultTap,
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Text(
                  'Scanned result: $scannedResult',
                  style: const TextStyle(
                    fontSize: 20,
                    color: Color.fromARGB(255, 0, 0, 0),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          GestureDetector(
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (context)=>Scanimmobilisation(operator: widget.operator,)));
            },
            child: Card(
                elevation: 20,
                margin: EdgeInsets.symmetric(vertical: 10),
                child: Container(
                  height: 60,
                  child: Center(
                    child: ListTile(
                      leading: Icon(Icons.qr_code, size: 40, color: Colors.green),
                      title: Text('Scan Immobilisation', style: TextStyle(fontSize: 25),),
                    ),
                  ),
                ),
              ),
          ),
          SizedBox(height: 20),
          
          // ✅ Call _showLogoutDialog when button is pressed
          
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
