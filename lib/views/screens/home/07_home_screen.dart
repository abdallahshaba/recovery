import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:recovery_companion/config/routes_config.dart';
import 'package:recovery_companion/config/theme_config.dart';
import 'package:recovery_companion/controllers/auth_controller.dart';
import 'package:recovery_companion/controllers/diary_controller.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<DiaryController>().loadEntries();
    });
  }

  @override
  Widget build(BuildContext context) {
    final authController = context.watch<AuthController>();
    final userName = authController.currentUser?.name ?? 'مستخدم';

    return Scaffold(
      appBar: AppBar(
        title: const Text('رفيق التعافي'),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {
              Navigator.pushNamed(context, RoutesConfig.notifications);
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    const CircleAvatar(
                      radius: 30,
                      backgroundColor: ThemeConfig.primaryColor,
                      child: Icon(Icons.person, size: 35, color: Colors.white),
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'مرحباً، $userName',
                            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            'كيف حالك اليوم؟',
                            style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text('اليوم', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: Card(
                    child: InkWell(
                      onTap: () => Navigator.pushNamed(context, RoutesConfig.addDiary),
                      borderRadius: BorderRadius.circular(16),
                      child: Container(
                        padding: const EdgeInsets.all(20),
                        child: const Column(
                          children: [
                            Icon(Icons.edit_note, size: 40, color: ThemeConfig.primaryColor),
                            SizedBox(height: 10),
                            Text('سجل يومياتك', style: TextStyle(fontSize: 14), textAlign: TextAlign.center),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Card(
                    child: InkWell(
                      onTap: () => Navigator.pushNamed(context, RoutesConfig.skillsLibrary),
                      borderRadius: BorderRadius.circular(16),
                      child: Container(
                        padding: const EdgeInsets.all(20),
                        child: const Column(
                          children: [
                            Icon(Icons.psychology, size: 40, color: ThemeConfig.secondaryColor),
                            SizedBox(height: 10),
                            Text('مهارات DBT', style: TextStyle(fontSize: 14), textAlign: TextAlign.center),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            const Text('إحصائيات سريعة', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Consumer<DiaryController>(
              builder: (context, diaryController, _) {
                return Row(
                  children: [
                    Expanded(
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.all(15),
                          child: Column(
                            children: [
                              const Icon(Icons.edit_calendar, size: 30, color: ThemeConfig.primaryColor),
                              const SizedBox(height: 10),
                              Text(
                                '${diaryController.entries.length}',
                                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: ThemeConfig.primaryColor),
                              ),
                              const SizedBox(height: 5),
                              const Text('يوميات مسجلة', style: TextStyle(fontSize: 12), textAlign: TextAlign.center),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.all(15),
                          child: Column(
                            children: [
                              const Icon(Icons.mood, size: 30, color: ThemeConfig.secondaryColor),
                              const SizedBox(height: 10),
                              Text(
                                diaryController.getAverageMood().toStringAsFixed(1),
                                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: ThemeConfig.secondaryColor),
                              ),
                              const SizedBox(height: 5),
                              const Text('متوسط المزاج', style: TextStyle(fontSize: 12), textAlign: TextAlign.center),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
             SizedBox(height: 20),
            const Text('أدوات إضافية', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: Card(
                    child: InkWell(
                      onTap: () => Navigator.pushNamed(context, RoutesConfig.chatList),
                      borderRadius: BorderRadius.circular(16),
                      child: Container(
                        padding: const EdgeInsets.all(20),
                        child: const Column(
                          children: [
                            Icon(Icons.chat, size: 40, color: Colors.blue),
                            SizedBox(height: 10),
                            Text('المحادثات', style: TextStyle(fontSize: 14), textAlign: TextAlign.center),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Card(
                    child: InkWell(
                      onTap: () => Navigator.pushNamed(context, RoutesConfig.appointments),
                      borderRadius: BorderRadius.circular(16),
                      child: Container(
                        padding: const EdgeInsets.all(20),
                        child: const Column(
                          children: [
                            Icon(Icons.calendar_today, size: 40, color: Colors.orange),
                            SizedBox(height: 10),
                            Text('المواعيد', style: TextStyle(fontSize: 14), textAlign: TextAlign.center),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: Card(
                    child: InkWell(
                      onTap: () => Navigator.pushNamed(context, RoutesConfig.medications),
                      borderRadius: BorderRadius.circular(16),
                      child: Container(
                        padding: const EdgeInsets.all(20),
                        child: const Column(
                          children: [
                            Icon(Icons.medication, size: 40, color: Colors.red),
                            SizedBox(height: 10),
                            Text('الأدوية', style: TextStyle(fontSize: 14), textAlign: TextAlign.center),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Card(
                    child: InkWell(
                      onTap: () => Navigator.pushNamed(context, RoutesConfig.goals),
                      borderRadius: BorderRadius.circular(16),
                      child: Container(
                        padding: const EdgeInsets.all(20),
                        child: const Column(
                          children: [
                            Icon(Icons.emoji_events, size: 40, color: Colors.green),
                            SizedBox(height: 10),
                            Text('الأهداف', style: TextStyle(fontSize: 14), textAlign: TextAlign.center),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}