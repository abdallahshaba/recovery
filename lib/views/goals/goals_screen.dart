import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:recovery_companion/controllers/language_controller.dart';
import 'package:recovery_companion/config/theme_config.dart';

class GoalsScreen extends StatelessWidget {
  const GoalsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final lang = context.watch<LanguageController>();

    return Scaffold(
      appBar: AppBar(
        title: Text(lang.translate('الأهداف', 'Goals')),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildGoalCard(
            lang.translate('ممارسة التأمل يومياً', 'Practice daily meditation'),
            75,
            ThemeConfig.secondaryColor,
          ),
          _buildGoalCard(
            lang.translate('تسجيل اليوميات 5 أيام في الأسبوع', 'Journal 5 days a week'),
            60,
            ThemeConfig.primaryColor,
          ),
          _buildGoalCard(
            lang.translate('استخدام مهارة DBT عند الشعور بالضيق', 'Use DBT skill when distressed'),
            40,
            ThemeConfig.accentColor,
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildGoalCard(String title, int progress, Color color) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: LinearProgressIndicator(
                    value: progress / 100,
                    backgroundColor: Colors.grey.shade200,
                    valueColor: AlwaysStoppedAnimation<Color>(color),
                    minHeight: 8,
                  ),
                ),
                const SizedBox(width: 10),
                Text('$progress%', style: TextStyle(fontWeight: FontWeight.bold, color: color)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}