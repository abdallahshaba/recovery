import 'package:flutter/material.dart';

class GroundingExerciseScreen extends StatelessWidget {
  const GroundingExerciseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('تمارين التأريض')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          Card(child: ListTile(leading: Text('5', style: TextStyle(fontSize: 30)), title: Text('أشياء تراها'))),
          Card(child: ListTile(leading: Text('4', style: TextStyle(fontSize: 30)), title: Text('أشياء تلمسها'))),
          Card(child: ListTile(leading: Text('3', style: TextStyle(fontSize: 30)), title: Text('أشياء تسمعها'))),
          Card(child: ListTile(leading: Text('2', style: TextStyle(fontSize: 30)), title: Text('أشياء تشمها'))),
          Card(child: ListTile(leading: Text('1', style: TextStyle(fontSize: 30)), title: Text('شيء تتذوقه'))),
        ],
      ),
    );
  }
}