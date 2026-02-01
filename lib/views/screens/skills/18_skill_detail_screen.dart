import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:recovery_companion/controllers/skills_controller.dart';
import 'package:recovery_companion/config/theme_config.dart';

class SkillDetailScreen extends StatelessWidget {
  final String skillId;
  const SkillDetailScreen({super.key, required this.skillId});

  @override
  Widget build(BuildContext context) {
    final skillsController = context.watch<SkillsController>();
    final skill = skillsController.getSkillById(skillId);

    if (skill == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('تفاصيل المهارة')),
        body: const Center(child: Text('المهارة غير موجودة')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(skill.title),
        actions: [
          IconButton(
            icon: Icon(skill.isFavorite ? Icons.favorite : Icons.favorite_border),
            onPressed: () => skillsController.toggleFavorite(skillId),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(skill.module, style: const TextStyle(color: ThemeConfig.primaryColor, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  Text(skill.description, style: const TextStyle(fontSize: 16)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          const Text('الخطوات', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          ...skill.steps.asMap().entries.map((entry) => Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: ThemeConfig.primaryColor,
                child: Text('${entry.key + 1}', style: const TextStyle(color: Colors.white)),
              ),
              title: Text(entry.value),
            ),
          )),
        ],
      ),
    );
  }
}