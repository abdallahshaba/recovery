import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:recovery_companion/config/routes_config.dart';
import 'package:recovery_companion/controllers/auth_controller.dart';
import 'package:recovery_companion/controllers/language_controller.dart';

class ChatListScreen extends StatelessWidget {
  const ChatListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final lang = context.watch<LanguageController>();
    final auth = context.watch<AuthController>();
    
    // قائمة وهمية للدكاترة (في التطبيق الحقيقي ستأتي من قاعدة البيانات)
    final doctors = [
      {'id': 'doc1', 'name': 'د. أحمد محمد', 'specialty': 'DBT Specialist'},
      {'id': 'doc2', 'name': 'د. سارة علي', 'specialty': 'Clinical Psychologist'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(lang.translate('المحادثات', 'Chats')),
      ),
      body: ListView.builder(
        itemCount: doctors.length,
        itemBuilder: (context, index) {
          final doctor = doctors[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              leading: CircleAvatar(
                child: Text(doctor['name']![0]),
              ),
              title: Text(doctor['name']!),
              subtitle: Text(doctor['specialty']!),
              trailing: const Icon(Icons.chat_bubble_outline),
              onTap: () {
                Navigator.pushNamed(
                  context,
                  RoutesConfig.chat,
                  arguments: {
                    'doctorId': doctor['id'],
                    'doctorName': doctor['name'],
                  },
                );
              },
            ),
          );
        },
      ),
    );
  }
}