import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:provider/provider.dart';
import 'package:recovery_companion/controllers/diary_controller.dart';
import 'package:recovery_companion/config/theme_config.dart';

class MoodChartScreen extends StatelessWidget {
  const MoodChartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final diaryController = context.watch<DiaryController>();
    final entries = diaryController.entries.take(7).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('رسم بياني للمزاج')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: LineChart(
              LineChartData(
                gridData: const FlGridData(show: true),
                titlesData: const FlTitlesData(show: true),
                borderData: FlBorderData(show: true),
                lineBarsData: [
                  LineChartBarData(
                    spots: entries.asMap().entries.map((e) => FlSpot(e.key.toDouble(), e.value.moodLevel.toDouble())).toList(),
                    isCurved: true,
                    color: ThemeConfig.primaryColor,
                    barWidth: 3,
                    dotData: const FlDotData(show: true),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}