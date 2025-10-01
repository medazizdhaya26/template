import 'package:flutter/material.dart';
import 'package:tetwithchat/models/Admin.dart';

class AdminScreen extends StatelessWidget {
  final Admin admin;

  const AdminScreen({ required this.admin });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Admin : ${admin.username}')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Avatar and Admin Info
            Center(
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundImage:  AssetImage('assets/adminimage.jpg'),
                  ),
                  SizedBox(height: 8),
                  Text(
                    '${admin.username}',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  Text('Description'),
                ],
              ),
            ),
            SizedBox(height: 20),

            // Cards Layout using Stack
            Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    // Inventory Card with Stack
                    SizedBox(
                      width: 150,
                      height: 150,
                      child: Stack(
                        children: [
                          Positioned.fill(
                            child: Image.asset(
                              'assets/inventaire.jpeg', 
                              fit: BoxFit.cover,
                            ),
                          ),
                          Center(
                            child: Text(
                              'Inventory',
                              style: TextStyle(
                                color: const Color.fromARGB(255, 0, 0, 0),
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    // User Card with Stack
                    SizedBox(
                      width: 150,
                      height: 150,
                      child: Stack(
                        children: [
                          Positioned.fill(
                            child: Image.asset(
                              'assets/user.png', 
                              fit: BoxFit.cover,
                            ),
                          ),
                          Center(
                            child: Text(
                              'User',
                              style: TextStyle(
                                color: const Color.fromARGB(255, 0, 0, 0),
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    // Immobilisation Card with Stack
                    SizedBox(
                      width: 150,
                      height: 150,
                      child: Stack(
                        children: [
                          Positioned.fill(
                            child: Image.asset(
                              'assets/immobolisation.jpeg', 
                              fit: BoxFit.cover,
                            ),
                          ),
                          Center(
                            child: Text(
                              'Immobilisation',
                              style: TextStyle(
                                color: const Color.fromARGB(255, 0, 0, 0),
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Emplacement Card with Stack
                    SizedBox(
                      width: 150,
                      height: 150,
                      child: Stack(
                        children: [
                          Positioned.fill(
                            child: Image.asset(
                              'assets/emplacement.png', 
                              fit: BoxFit.cover,
                            ),
                          ),
                          Center(
                            child: Text(
                              'Emplacement',
                              style: TextStyle(
                                color: const Color.fromARGB(255, 0, 0, 0),
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
