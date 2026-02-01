import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:recovery_companion/controllers/skills_controller.dart';
import 'package:recovery_companion/config/routes_config.dart';
import 'package:recovery_companion/config/app_config.dart';
import 'package:recovery_companion/config/theme_config.dart';

class SkillsLibraryScreen extends StatelessWidget {
  const SkillsLibraryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('مكتبة المهارات')),
      body: Consumer<SkillsController>(
        builder: (context, skillsController, _) {
          if (skillsController.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              const Text('وحدات DBT الأربعة', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 15),
              _buildModuleCard(context, AppConfig.dbtModules[0], Icons.self_improvement, ThemeConfig.primaryColor, RoutesConfig.mindfulness),
              _buildModuleCard(context, AppConfig.dbtModules[1], Icons.favorite, ThemeConfig.accentColor, RoutesConfig.distressTolerance),
              _buildModuleCard(context, AppConfig.dbtModules[2], Icons.psychology, ThemeConfig.secondaryColor, RoutesConfig.emotionRegulation),
              _buildModuleCard(context, AppConfig.dbtModules[3], Icons.people, Colors.orange, RoutesConfig.interpersonal),
            ],
          );
        },
      ),
    );
  }

  Widget _buildModuleCard(BuildContext context, String title, IconData icon, Color color, String route) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(backgroundColor: color.withOpacity(0.1), child: Icon(icon, color: color)),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () => Navigator.pushNamed(context, route),
      ),
    );
  }
}