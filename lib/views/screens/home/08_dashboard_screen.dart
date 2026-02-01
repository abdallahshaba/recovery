import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:recovery_companion/controllers/diary_controller.dart';
import 'package:recovery_companion/config/theme_config.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('لوحة التحكم')),
      body: Consumer<DiaryController>(
        builder: (context, diaryController, _) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('إحصائياتك', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            children: [
                              const Icon(Icons.edit_calendar, size: 40, color: ThemeConfig.primaryColor),
                              const SizedBox(height: 10),
                              Text(
                                '${diaryController.entries.length}',
                                style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: ThemeConfig.primaryColor),
                              ),
                              const SizedBox(height: 5),
                              const Text('عدد اليوميات', style: TextStyle(fontSize: 12), textAlign: TextAlign.center),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            children: [
                              const Icon(Icons.mood, size: 40, color: ThemeConfig.secondaryColor),
                              const SizedBox(height: 10),
                              Text(
                                diaryController.getAverageMood().toStringAsFixed(1),
                                style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: ThemeConfig.secondaryColor),
                              ),
                              const SizedBox(height: 5),
                              const Text('متوسط المزاج', style: TextStyle(fontSize: 12), textAlign: TextAlign.center),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}