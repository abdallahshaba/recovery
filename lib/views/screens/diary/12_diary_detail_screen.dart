import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:recovery_companion/controllers/diary_controller.dart';
import 'package:intl/intl.dart';

class DiaryDetailScreen extends StatelessWidget {
  final String diaryId;
  const DiaryDetailScreen({super.key, required this.diaryId});

  @override
  Widget build(BuildContext context) {
    final diaryController = context.watch<DiaryController>();
    final entry = diaryController.getEntryById(diaryId);

    if (entry == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('تفاصيل اليومية')),
        body: const Center(child: Text('اليومية غير موجودة')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('تفاصيل اليومية'),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () async {
              final confirmed = await showDialog<bool>(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('حذف اليومية'),
                  content: const Text('هل أنت متأكد من حذف هذه اليومية؟'),
                  actions: [
                    TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('إلغاء')),
                    TextButton(onPressed: () => Navigator.pop(context, true), child: const Text('حذف')),
                  ],
                ),
              );
              if (confirmed == true && context.mounted) {
                await diaryController.deleteEntry(diaryId);
                if (context.mounted) Navigator.pop(context);
              }
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('التاريخ: ${DateFormat('yyyy-MM-dd').format(entry.date)}', style: const TextStyle(fontSize: 16)),
                  const SizedBox(height: 10),
                  Text('المزاج: ${entry.moodLevel}/10', style: const TextStyle(fontSize: 16)),
                  Text('الضغط: ${entry.stressLevel}/10', style: const TextStyle(fontSize: 16)),
                  if (entry.moodEmoji != null) ...[
                    const SizedBox(height: 10),
                    Text('الإيموجي: ${entry.moodEmoji}', style: const TextStyle(fontSize: 24)),
                  ],
                  if (entry.behaviors.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    const Text('السلوكيات:', style: TextStyle(fontWeight: FontWeight.bold)),
                    ...entry.behaviors.map((b) => Text('• $b')),
                  ],
                  if (entry.notes != null && entry.notes!.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    const Text('ملاحظات:', style: TextStyle(fontWeight: FontWeight.bold)),
                    Text(entry.notes!),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}