import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:recovery_companion/controllers/language_controller.dart';
import 'package:recovery_companion/config/routes_config.dart';

class PatientsListScreen extends StatelessWidget {
  const PatientsListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final lang = context.watch<LanguageController>();

    final patients = [
      {'id': 'p1', 'name': 'أحمد محمود', 'lastSession': '2026-01-28', 'progress': 75},
      {'id': 'p2', 'name': 'فاطمة عبدالله', 'lastSession': '2026-01-30', 'progress': 60},
      {'id': 'p3', 'name': 'محمد حسن', 'lastSession': '2026-01-25', 'progress': 45},
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(lang.translate('قائمة المرضى', 'Patients List')),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: patients.length,
        itemBuilder: (context, index) {
          final patient = patients[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: CircleAvatar(
                child: Text('uuuu'),
              ),
              title: Text('dddd'),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('${lang.translate('آخر جلسة:', 'Last session:')} ${patient['lastSession']}'),
                  const SizedBox(height: 4),
                  LinearProgressIndicator(
                    value: (patient['progress'] as int) / 100,
                    backgroundColor: Colors.grey.shade200,
                    minHeight: 4,
                  ),
                ],
              ),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                Navigator.pushNamed(
                  context,
                  RoutesConfig.patientProgress,
                  arguments: {'patientId': patient['id']},
                );
              },
            ),
          );
        },
      ),
    );
  }
}