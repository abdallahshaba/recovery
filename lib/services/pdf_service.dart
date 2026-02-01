import 'dart:io';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:path_provider/path_provider.dart';
import 'package:recovery_companion/models/diary_entry_model.dart';

class PdfService {
  static Future<File> generateWeeklyReport({
    required List<DiaryEntryModel> entries,
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    final pdf = pw.Document();
    
    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text(
                'التقرير الأسبوعي',
                style: pw.TextStyle(
                  fontSize: 24,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
              pw.SizedBox(height: 20),
              pw.Text('من ${_formatDate(startDate)} إلى ${_formatDate(endDate)}'),
              pw.SizedBox(height: 30),
              _buildSummaryTable(entries),
            ],
          );
        },
      ),
    );
    
    final output = await getTemporaryDirectory();
    final file = File('${output.path}/weekly_report_${DateTime.now().millisecondsSinceEpoch}.pdf');
    await file.writeAsBytes(await pdf.save());
    
    return file;
  }
  
  static pw.Widget _buildSummaryTable(List<DiaryEntryModel> entries) {
    if (entries.isEmpty) {
      return pw.Text('لا توجد بيانات متاحة');
    }
    
    final avgMood = entries.map((e) => e.moodLevel).reduce((a, b) => a + b) / entries.length;
    final avgStress = entries.map((e) => e.stressLevel).reduce((a, b) => a + b) / entries.length;
    
    return pw.Table(
      border: pw.TableBorder.all(),
      children: [
        pw.TableRow(
          children: [
            pw.Padding(
              padding: const pw.EdgeInsets.all(8),
              child: pw.Text('المؤشر'),
            ),
            pw.Padding(
              padding: const pw.EdgeInsets.all(8),
              child: pw.Text('القيمة'),
            ),
          ],
        ),
        pw.TableRow(
          children: [
            pw.Padding(padding: const pw.EdgeInsets.all(8), child: pw.Text('عدد اليوميات')),
            pw.Padding(padding: const pw.EdgeInsets.all(8), child: pw.Text('${entries.length}')),
          ],
        ),
        pw.TableRow(
          children: [
            pw.Padding(padding: const pw.EdgeInsets.all(8), child: pw.Text('متوسط المزاج')),
            pw.Padding(padding: const pw.EdgeInsets.all(8), child: pw.Text('${avgMood.toStringAsFixed(1)}/10')),
          ],
        ),
        pw.TableRow(
          children: [
            pw.Padding(padding: const pw.EdgeInsets.all(8), child: pw.Text('متوسط الضغط')),
            pw.Padding(padding: const pw.EdgeInsets.all(8), child: pw.Text('${avgStress.toStringAsFixed(1)}/10')),
          ],
        ),
      ],
    );
  }
  
  static String _formatDate(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }
  
  static Future<void> sharePdf(File file) async {
    await Printing.sharePdf(
      bytes: await file.readAsBytes(),
      filename: 'weekly_report.pdf',
    );
  }
}