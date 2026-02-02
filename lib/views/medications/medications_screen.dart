import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:recovery_companion/controllers/language_controller.dart';

class MedicationsScreen extends StatelessWidget {
  const MedicationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final lang = context.watch<LanguageController>();

    return Scaffold(
      appBar: AppBar(
        title: Text(lang.translate('الأدوية', 'Medications')),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildMedicationCard(
            'Sertraline',
            '50mg',
            lang.translate('مرة واحدة يومياً', 'Once daily'),
            '08:00',
          ),
          _buildMedicationCard(
            'Quetiapine',
            '25mg',
            lang.translate('مرتين يومياً', 'Twice daily'),
            '08:00, 20:00',
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildMedicationCard(String name, String dosage, String frequency, String times) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: const CircleAvatar(
          child: Icon(Icons.medication),
        ),
        title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('$dosage - $frequency'),
            Text(times, style: const TextStyle(fontSize: 12)),
          ],
        ),
        trailing: Switch(value: true, onChanged: (v) {}),
      ),
    );
  }
}