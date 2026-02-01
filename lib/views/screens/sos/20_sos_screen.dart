import 'package:flutter/material.dart';
import 'package:recovery_companion/config/routes_config.dart';
import 'package:recovery_companion/config/theme_config.dart';

class SOSScreen extends StatelessWidget {
  const SOSScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black87,
      appBar: AppBar(
        backgroundColor: ThemeConfig.sosColor,
        title: const Text('وضع الطوارئ', style: TextStyle(color: Colors.white)),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.emergency, size: 100, color: Colors.white),
            const SizedBox(height: 30),
            const Text(
              'كيف يمكنني مساعدتك؟',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 40),
            _buildSOSButton(context, 'تمارين التنفس', Icons.air, RoutesConfig.breathingExercise),
            const SizedBox(height: 15),
            _buildSOSButton(context, 'تمارين التأريض', Icons.psychology, RoutesConfig.groundingExercise),
            const SizedBox(height: 15),
            _buildSOSButton(context, 'مهارات TIPP', Icons.favorite, RoutesConfig.tippSkills),
            const SizedBox(height: 15),
            _buildSOSButton(context, 'دليل الأزمات', Icons.book, RoutesConfig.crisisGuide),
          ],
        ),
      ),
    );
  }

  Widget _buildSOSButton(BuildContext context, String title, IconData icon, String route) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: () => Navigator.pushNamed(context, route),
        icon: Icon(icon, size: 30),
        label: Text(title, style: const TextStyle(fontSize: 18)),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          padding: const EdgeInsets.symmetric(vertical: 20),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        ),
      ),
    );
  }
}