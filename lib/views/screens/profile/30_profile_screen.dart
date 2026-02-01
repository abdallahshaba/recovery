import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:recovery_companion/controllers/auth_controller.dart';
import 'package:recovery_companion/config/routes_config.dart';
import 'package:recovery_companion/config/theme_config.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authController = context.watch<AuthController>();
    final user = authController.currentUser;

    return Scaffold(
      appBar: AppBar(title: const Text('الملف الشخصي')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  const CircleAvatar(radius: 50, backgroundColor: ThemeConfig.primaryColor, child: Icon(Icons.person, size: 50, color: Colors.white)),
                  const SizedBox(height: 15),
                  Text(user?.name ?? 'مستخدم', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  Text(user?.email ?? '', style: TextStyle(color: Colors.grey.shade600)),
                  const SizedBox(height: 15),
                  ElevatedButton.icon(
                    onPressed: () => Navigator.pushNamed(context, RoutesConfig.editProfile),
                    icon: const Icon(Icons.edit),
                    label: const Text('تعديل الملف الشخصي'),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          _buildMenuItem(context, 'الإعدادات', Icons.settings, RoutesConfig.settings),
          _buildMenuItem(context, 'الإشعارات', Icons.notifications, RoutesConfig.notifications),
          _buildMenuItem(context, 'المظهر', Icons.palette, RoutesConfig.theme),
          _buildMenuItem(context, 'حول التطبيق', Icons.info, RoutesConfig.about),
          const SizedBox(height: 20),
          ElevatedButton.icon(
            onPressed: () async {
              await authController.logout();
              if (context.mounted) {
                Navigator.pushNamedAndRemoveUntil(context, RoutesConfig.login, (route) => false);
              }
            },
            icon: const Icon(Icons.logout),
            label: const Text('تسجيل الخروج'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem(BuildContext context, String title, IconData icon, String route) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Icon(icon),
        title: Text(title),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () => Navigator.pushNamed(context, route),
      ),
    );
  }
}