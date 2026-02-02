import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:recovery_companion/controllers/language_controller.dart';

class TreatmentPlanScreen extends StatelessWidget {
  const TreatmentPlanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final lang = context.watch<LanguageController>();

    return Scaffold(
      appBar: AppBar(
        title: Text(lang.translate('خطة العلاج', 'Treatment Plan')),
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
                  Text(
                    lang.translate('الأهداف الرئيسية', 'Main Goals'),
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  _buildGoalItem(lang.translate('تقليل الأعراض الاكتئابية', 'Reduce depressive symptoms')),
                  _buildGoalItem(lang.translate('تحسين المهارات الاجتماعية', 'Improve social skills')),
                  _buildGoalItem(lang.translate('تطوير استراتيجيات التكيف', 'Develop coping strategies')),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGoalItem(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          const Icon(Icons.check_circle, color: Colors.green),
          const SizedBox(width: 10),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 16))),
        ],
      ),
    );
  }
}