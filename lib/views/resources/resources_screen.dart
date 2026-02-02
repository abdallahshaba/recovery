import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:recovery_companion/controllers/language_controller.dart';

class ResourcesScreen extends StatelessWidget {
  const ResourcesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final lang = context.watch<LanguageController>();

    return Scaffold(
      appBar: AppBar(
        title: Text(lang.translate('المكتبة التعليمية', 'Learning Resources')),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildResourceCard(
            lang.translate('ما هو DBT؟', 'What is DBT?'),
            lang.translate('مقدمة شاملة للعلاج السلوكي الجدلي', 'Comprehensive intro to DBT'),
            Icons.book,
            Colors.blue,
          ),
          _buildResourceCard(
            lang.translate('تمارين التنفس', 'Breathing Exercises'),
            lang.translate('دليل مصور لتمارين التنفس', 'Illustrated breathing guide'),
            Icons.air,
            Colors.green,
          ),
          _buildResourceCard(
            lang.translate('فيديوهات تعليمية', 'Tutorial Videos'),
            lang.translate('مقاطع فيديو لتعلم المهارات', 'Skill-building videos'),
            Icons.video_library,
            Colors.red,
          ),
          _buildResourceCard(
            lang.translate('قصص نجاح', 'Success Stories'),
            lang.translate('قصص ملهمة من متعافين', 'Inspiring recovery stories'),
            Icons.psychology,
            Colors.purple,
          ),
        ],
      ),
    );
  }

  Widget _buildResourceCard(String title, String subtitle, IconData icon, Color color) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withOpacity(0.2),
          child: Icon(icon, color: color),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {},
      ),
    );
  }
}