import 'package:flutter/material.dart';
import 'login_screen.dart';

void main() {
  runApp(const MultiLevelNavigationApp());
}

class MultiLevelNavigationApp extends StatelessWidget {
  const MultiLevelNavigationApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Multi-Level Navigation App',
      home: const LoginScreen(),
    );
  }
}