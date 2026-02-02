import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:recovery_companion/controllers/language_controller.dart';
import 'package:recovery_companion/config/theme_config.dart';

class AppointmentsScreen extends StatelessWidget {
  const AppointmentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final lang = context.watch<LanguageController>();

    return Scaffold(
      appBar: AppBar(
        title: Text(lang.translate('المواعيد', 'Appointments')),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildAppointmentCard(
            lang.translate('موعد قادم', 'Upcoming'),
            lang.translate('الأحد، 5 فبراير 2026', 'Sunday, Feb 5, 2026'),
            '10:00 صباحاً',
            'د. أحمد محمد',
            ThemeConfig.primaryColor,
          ),
          _buildAppointmentCard(
            lang.translate('موعد قادم', 'Upcoming'),
            lang.translate('الأربعاء، 8 فبراير 2026', 'Wednesday, Feb 8, 2026'),
            '2:00 مساءً',
            'د. سارة علي',
            ThemeConfig.secondaryColor,
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _showAddAppointmentDialog(context, lang);
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildAppointmentCard(String status, String date, String time, String doctor, Color color) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(status, style: TextStyle(color: color, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                const Icon(Icons.calendar_today, size: 20),
                const SizedBox(width: 8),
                Text(date, style: const TextStyle(fontSize: 16)),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.access_time, size: 20),
                const SizedBox(width: 8),
                Text(time, style: const TextStyle(fontSize: 16)),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.person, size: 20),
                const SizedBox(width: 8),
                Text(doctor, style: const TextStyle(fontSize: 16)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showAddAppointmentDialog(BuildContext context, LanguageController lang) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(lang.translate('موعد جديد', 'New Appointment')),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              decoration: InputDecoration(
                labelText: lang.translate('التاريخ', 'Date'),
                prefixIcon: const Icon(Icons.calendar_today),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              decoration: InputDecoration(
                labelText: lang.translate('الوقت', 'Time'),
                prefixIcon: const Icon(Icons.access_time),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(lang.translate('إلغاء', 'Cancel')),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: Text(lang.translate('حفظ', 'Save')),
          ),
        ],
      ),
    );
  }
}