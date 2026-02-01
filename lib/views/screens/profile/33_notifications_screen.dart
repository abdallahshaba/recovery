import 'package:flutter/material.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  bool _dailyReminder = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('إعدادات الإشعارات')),
      body: ListView(
        children: [
          SwitchListTile(
            title: const Text('تذكير يومي'),
            subtitle: const Text('تلقي تذكير يومي لتسجيل اليوميات'),
            value: _dailyReminder,
            onChanged: (value) => setState(() => _dailyReminder = value),
          ),
        ],
      ),
    );
  }
}