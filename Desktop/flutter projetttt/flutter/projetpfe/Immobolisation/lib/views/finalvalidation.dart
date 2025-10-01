import 'package:flutter/material.dart';
import 'package:tetwithchat/models/Operator.dart';
import 'package:tetwithchat/views/operateurScreen.dart';

class Finalvalidation extends StatefulWidget {
  final Operator operator;
  const Finalvalidation({super.key, required this.operator});

  @override
  State<Finalvalidation> createState() => _FinalvalidationState();
}

class _FinalvalidationState extends State<Finalvalidation> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Final validation'),
      ),
      body: Center( // Added Center for alignment
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center, // Align to center
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text('data'),
            Text('data'),
            Text('data'),
            Text('data'),
            SizedBox(height: 20), // Added spacing
            ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => OperatorScreen(operator: widget.operator),
                  ),
                );
              },
              icon: Icon(Icons.check), // Added an icon
              label: Text('Confirmer'), // Fixed incorrect Text() usage
            ),
          ],
        ),
      ),
    );
  }
}
