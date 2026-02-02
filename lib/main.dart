import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:recovery_companion/config/app_config.dart';
import 'package:recovery_companion/config/theme_config.dart';
import 'package:recovery_companion/config/routes_config.dart';
import 'package:recovery_companion/controllers/auth_controller.dart';
import 'package:recovery_companion/controllers/diary_controller.dart';
import 'package:recovery_companion/controllers/skills_controller.dart';
import 'package:recovery_companion/controllers/theme_controller.dart';
import 'package:recovery_companion/controllers/language_controller.dart';
import 'package:recovery_companion/controllers/chat_controller.dart';
import 'package:recovery_companion/services/database_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  await DatabaseService.initialize();
  tz.initializeTimeZones();
  //await NotificationService.initialize();
  
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );
  
  runApp(const RecoveryCompanionApp());
}

class RecoveryCompanionApp extends StatelessWidget {
  const RecoveryCompanionApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => LanguageController()),
        ChangeNotifierProvider(create: (_) => AuthController()),
        ChangeNotifierProvider(create: (_) => DiaryController()),
        ChangeNotifierProvider(create: (_) => SkillsController()),
        ChangeNotifierProvider(create: (_) => ThemeController()),
        ChangeNotifierProvider(create: (_) => ChatController()),
      ],
      child: Consumer2<ThemeController, LanguageController>(
        builder: (context, themeController, langController, _) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: AppConfig.appName,
            theme: ThemeConfig.lightTheme,
            darkTheme: ThemeConfig.darkTheme,
            themeMode: themeController.themeMode,
            initialRoute: RoutesConfig.splash,
            onGenerateRoute: RoutesConfig.generateRoute,
            locale: langController.locale,
          );
        },
      ),
    );
  }
}