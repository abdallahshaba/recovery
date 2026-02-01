import 'package:flutter/material.dart';

class TippSkillsScreen extends StatelessWidget {
  const TippSkillsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('مهارات TIPP')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          Card(child: ListTile(title: Text('T - Temperature: غيّر حرارة الوجه'))),
          Card(child: ListTile(title: Text('I - Intense Exercise: تمرين مكثف'))),
          Card(child: ListTile(title: Text('P - Paced Breathing: تنفس منظم'))),
          Card(child: ListTile(title: Text('P - Progressive Relaxation: استرخاء تدريجي'))),
        ],
      ),
    );
  }
}