import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:recovery_companion/controllers/skills_controller.dart';
import 'package:recovery_companion/config/routes_config.dart';

class EmotionRegulationScreen extends StatelessWidget {
  const EmotionRegulationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final skillsController = context.watch<SkillsController>();
    final skills = skillsController.getSkillsByModule('تنظيم المشاعر');

    return Scaffold(
      appBar: AppBar(title: const Text('مهارات تنظيم المشاعر')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: skills.length,
        itemBuilder: (context, index) {
          final skill = skills[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              title: Text(skill.title, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(skill.description, maxLines: 2, overflow: TextOverflow.ellipsis),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () => Navigator.pushNamed(context, RoutesConfig.skillDetail, arguments: {'skillId': skill.id}),
            ),
          );
        },
      ),
    );
  }
}