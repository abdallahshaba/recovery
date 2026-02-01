import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:recovery_companion/controllers/diary_controller.dart';
import 'package:recovery_companion/services/pdf_service.dart';

class ExportPdfScreen extends StatelessWidget {
  const ExportPdfScreen({super.key});

  Future<void> _exportPdf(BuildContext context) async {
    final diaryController = context.read<DiaryController>();
    final entries = diaryController.entries;
    
    if (entries.isEmpty) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('لا توجد بيانات لتصديرها')),
        );
      }
      return;
    }

    final now = DateTime.now();
    final startDate = now.subtract(const Duration(days: 7));
    
    final file = await PdfService.generateWeeklyReport(
      entries: entries,
      startDate: startDate,
      endDate: now,
    );

    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('تم إنشاء PDF بنجاح')),
      );
      await PdfService.sharePdf(file);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('تصدير PDF')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.picture_as_pdf, size: 100),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () => _exportPdf(context),
              icon: const Icon(Icons.download),
              label: const Text('تصدير التقرير الأسبوعي'),
            ),
          ],
        ),
      ),
    );
  }
}