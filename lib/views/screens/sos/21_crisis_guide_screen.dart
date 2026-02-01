import 'package:flutter/material.dart';

class CrisisGuideScreen extends StatelessWidget {
  const CrisisGuideScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('دليل الأزمات')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Text('دليل شامل للتعامل مع الأزمات النفسية', style: TextStyle(fontSize: 16)),
            ),
          ),
        ],
      ),
    );
  }
}