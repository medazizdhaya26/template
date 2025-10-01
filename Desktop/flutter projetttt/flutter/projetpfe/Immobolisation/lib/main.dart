import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tetwithchat/models/Operator.dart';
import 'package:tetwithchat/viewmodels/Emplacement_viewmodel.dart';
import 'package:tetwithchat/viewmodels/ImmobilisationViewModel.dart';
import 'package:tetwithchat/viewmodels/Inventory_viewmodel.dart';
import 'package:tetwithchat/viewmodels/admin_viewmodel.dart';
import 'package:tetwithchat/viewmodels/locationViewModel.dart';
import 'package:tetwithchat/viewmodels/login_viewmodel.dart';
import 'package:tetwithchat/viewmodels/operator_viewmodel.dart';
import 'package:tetwithchat/views/EmplacementScreen.dart';
import 'package:tetwithchat/views/ImmobilisationScreen.dart';
import 'package:tetwithchat/views/InventoryScreen.dart';
import 'package:tetwithchat/views/ScanBarcodeScreen.dart';
import 'package:tetwithchat/views/location_screen.dart';
import 'package:tetwithchat/views/loginScreen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AdminViewmodel()),
        ChangeNotifierProvider(create: (_) => OperatorViewModel()),
        ChangeNotifierProvider(
          create: (context) => LoginViewModel(
            operatorViewModel:
                Provider.of<OperatorViewModel>(context, listen: false),
            adminViewModel: Provider.of<AdminViewmodel>(context, listen: false),
          ),
        ),
        ChangeNotifierProvider(create: (_) => ImmobilisationViewModel()),
        ChangeNotifierProvider(create: (_) => EmplacementViewmodel()),
        ChangeNotifierProvider(create: (_) => InventoryViewmodel()),
        ChangeNotifierProvider(
          create: (context) => LocationViewModel(),
          child: LocationScreen(),
        )
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter QR Scanner',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: LoginScreen(),
    );
  }
}

class HomePage extends StatelessWidget {
  final Operator operator;

  const HomePage({super.key, required this.operator});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Home')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => LocationScreen()),
                );
              },
              child: const Text("عرض المواقع"),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) =>
                          ScanQRCodeScreen(operator: operator)),
                );
              },
              child: Text('Go to Scan Page'),
            ),
            // Other buttons for different screens
          ],
        ),
      ),
    );
  }
}
