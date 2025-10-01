import 'package:flutter/material.dart';
import '../models/Operator.dart';

class OperatorViewModel extends ChangeNotifier {
  final List<Operator> _operatorUsers = [
    Operator(username: 'Aymen', password: 'aymen', role: 'Operator', assignedLocation: 'Warehouse 1', id: 1),
    Operator(username: 'operator2', password: 'operator2pass', role: 'Operator', assignedLocation: 'Warehouse 2', id: 2),
  ];

  List<Operator> get operatorUsers => _operatorUsers;

  Operator? authenticate(String username, String password) {
    try {
      return _operatorUsers.firstWhere(
        (user) => user.username == username && user.password == password,
      );
    } catch (e) {
      return null;
    }
  }
}
