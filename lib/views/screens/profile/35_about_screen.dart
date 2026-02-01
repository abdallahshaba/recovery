import 'package:flutter/material.dart';
import 'package:recovery_companion/config/app_config.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('حول التطبيق')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Icon(Icons.favorite, size: 100, color: Color(AppConfig.primaryColor)),
          const SizedBox(height: 20),
          const Text(
            AppConfig.appName,
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 10),
          Text(
            'الإصدار ${AppConfig.appVersion}',
            style: TextStyle(color: Colors.grey.shade600),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 30),
          const Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'تطبيق رفيق التعافي هو تطبيق مساعد للأشخاص الذين يخضعون للعلاج السلوكي الجدلي (DBT). '
                'يوفر التطبيق أدوات لتتبع المزاج، تعلم مهارات DBT، والحصول على دعم فوري في لحظات الأزمات.',
                style: TextStyle(fontSize: 16, height: 1.5),
              ),
            ),
          ),
          const SizedBox(height: 20),
          const Card(
            child: ListTile(
              leading: Icon(Icons.email),
              title: Text('التواصل معنا'),
              subtitle: Text('support@recovery-companion.com'),
            ),
          ),
        ],
      ),
    );
  }
}