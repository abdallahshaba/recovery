import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:recovery_companion/config/routes_config.dart';
import 'package:recovery_companion/config/theme_config.dart';
import 'package:recovery_companion/controllers/diary_controller.dart';
import 'package:intl/intl.dart';

class DiaryScreen extends StatefulWidget {
  const DiaryScreen({super.key});

  @override
  State<DiaryScreen> createState() => _DiaryScreenState();
}

class _DiaryScreenState extends State<DiaryScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<DiaryController>().loadEntries();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('يومياتي'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {},
          ),
        ],
      ),
      body: Consumer<DiaryController>(
        builder: (context, diaryController, _) {
          if (diaryController.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (diaryController.entries.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.edit_note_outlined, size: 100, color: Colors.grey.shade300),
                  const SizedBox(height: 20),
                  Text('لا توجد يوميات بعد', style: TextStyle(fontSize: 18, color: Colors.grey.shade600)),
                  const SizedBox(height: 10),
                  ElevatedButton.icon(
                    onPressed: () {
                      Navigator.pushNamed(context, RoutesConfig.addDiary);
                    },
                    icon: const Icon(Icons.add),
                    label: const Text('إضافة يومية جديدة'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: ThemeConfig.primaryColor,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: diaryController.entries.length,
            itemBuilder: (context, index) {
              final entry = diaryController.entries[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: ThemeConfig.primaryColor.withOpacity(0.1),
                    child: Text(entry.moodEmoji ?? '😊', style: const TextStyle(fontSize: 24)),
                  ),
                  title: Text(DateFormat('yyyy-MM-dd').format(entry.date)),
                  subtitle: Text('المزاج: ${entry.moodLevel}/10 • الضغط: ${entry.stressLevel}/10'),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      RoutesConfig.diaryDetail,
                      arguments: {'diaryId': entry.id},
                    );
                  },
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, RoutesConfig.addDiary);
        },
        backgroundColor: ThemeConfig.primaryColor,
        child: const Icon(Icons.add),
      ),
    );
  }
}