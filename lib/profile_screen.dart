import 'package:flutter/material.dart';
import 'settings_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile"),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const SettingsScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Card(
            elevation: 8,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const CircleAvatar(
                    radius: 40,
                    backgroundColor: Colors.blue,
                    child: Icon(
                      Icons.person,
                      size: 45,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 20),

                  const Text(
                    "Navugga Deirdre Idah",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 20),
                  const Divider(),

                  const ListTile(
                    leading: Icon(Icons.email, color: Colors.blue),
                    title: Text("Email"),
                    subtitle: Text("idahdeirdre@gmail.com"),
                  ),

                  const ListTile(
                    leading: Icon(Icons.phone, color: Colors.green),
                    title: Text("Telephone"),
                    subtitle: Text("0756801681"),
                  ),

                  const ListTile(
                    leading: Icon(Icons.school, color: Colors.orange),
                    title: Text("Course"),
                    subtitle: Text("Diploma in Computer Science"),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}