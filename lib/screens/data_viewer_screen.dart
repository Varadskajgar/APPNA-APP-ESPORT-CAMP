import 'package:flutter/material.dart';

class DataViewerScreen extends StatelessWidget {
  const DataViewerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Data Viewer')),
      body: const Center(child: Text('Data Viewer Screen')),
    );
  }
} 