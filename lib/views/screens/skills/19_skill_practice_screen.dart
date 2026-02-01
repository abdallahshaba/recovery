import 'package:flutter/material.dart';

class SkillPracticeScreen extends StatelessWidget {
  final String skillId;
  const SkillPracticeScreen({super.key, required this.skillId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ممارسة المهارة')),
      body: Center(child: Text('ممارسة المهارة: $skillId')),
    );
  }
}