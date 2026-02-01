import 'package:flutter/material.dart';
import 'package:recovery_companion/config/routes_config.dart';

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('التقارير')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildReportCard(context, 'التقرير الأسبوعي', Icons.calendar_today, RoutesConfig.weeklyReport),
          _buildReportCard(context, 'رسم بياني للمزاج', Icons.show_chart, RoutesConfig.moodChart),
          _buildReportCard(context, 'التقدم', Icons.trending_up, RoutesConfig.progress),
          _buildReportCard(context, 'تصدير PDF', Icons.picture_as_pdf, RoutesConfig.exportPdf),
        ],
      ),
    );
  }

  Widget _buildReportCard(BuildContext context, String title, IconData icon, String route) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icon),
        title: Text(title),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () => Navigator.pushNamed(context, route),
      ),
    );
  }
}