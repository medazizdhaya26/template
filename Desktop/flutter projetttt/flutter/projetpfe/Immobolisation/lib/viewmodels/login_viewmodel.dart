import 'package:flutter/material.dart';
import 'package:tetwithchat/models/Admin.dart';
import 'package:tetwithchat/models/Operator.dart';
import 'package:tetwithchat/viewmodels/admin_viewmodel.dart';
import 'package:tetwithchat/viewmodels/operator_viewmodel.dart';


class LoginViewModel extends ChangeNotifier {
  
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool isLoading = false;
  bool isPasswordVisible = false;

  final AdminViewmodel adminViewModel;
  final OperatorViewModel operatorViewModel;

  LoginViewModel({required this.adminViewModel, required this.operatorViewModel});

  void togglePasswordVisibility() {
    isPasswordVisible = !isPasswordVisible;
    notifyListeners();
  }
  Operator? loggedInOperator;
  Admin? loggedInAdmin;

  Future<String?> login() async {
    isLoading = true;
    notifyListeners();

    String username = usernameController.text.trim();
    String password = passwordController.text.trim();

    await Future.delayed(Duration(seconds: 2)); // Simule un appel API

    final adminUser = adminViewModel.authenticate(username, password);
    final operatorUser = operatorViewModel.authenticate(username, password);

    isLoading = false;
    notifyListeners();

    if (adminUser != null) {
      loggedInAdmin = adminUser;
      return 'Admin';
    } else if (operatorUser != null) {
      loggedInOperator = operatorUser;
      return 'Operator';
    } else {
      return null;
    }
  }
}
