import 'package:flutter/material.dart';
import 'package:tetwithchat/models/Admin.dart';

class AdminViewmodel extends ChangeNotifier {
  final List<Admin> _adminUsers = [
    Admin(username: 'admin1', password: 'adminpass', role: 'Admin', id: 1),
    Admin(username: 'admin2', password: 'admin2pass', role: 'Admin', id: 2),
  ];

  List<Admin> get adminUsers => _adminUsers;

  Admin? authenticate(String username, String password){
    try{
      return _adminUsers.firstWhere((user) => user.username==username && user.password==password );
    }catch (e){
    return null;
  } 
  
}

}