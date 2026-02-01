import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:recovery_companion/controllers/diary_controller.dart';

class WeeklyReportScreen extends StatelessWidget {
  const WeeklyReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final diaryController = context.watch<DiaryController>();
    final weekEntries = diaryController.getEntriesForWeek(DateTime.now());

    return Scaffold(
      appBar: AppBar(title: const Text('التقرير الأسبوعي')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Text('عدد اليوميات: ${weekEntries.length}'),
                  Text('متوسط المزاج: ${diaryController.getAverageMood().toStringAsFixed(1)}'),
                  Text('متوسط الضغط: ${diaryController.getAverageStress().toStringAsFixed(1)}'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}