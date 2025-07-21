import 'package:flutter/material.dart';

class AdminGamesScreen extends StatelessWidget {
  const AdminGamesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Admin Games')),
      body: const Center(child: Text('Manage games here')),
    );
  }
} 