class AppConfig {
  static const String appName = 'رفيق التعافي';
  static const String appNameEn = 'Recovery Companion';
  static const String appVersion = '2.0.0';
  
  static const String localDatabaseName = 'recovery_companion.db';
  static const int databaseVersion = 2;
  
  // User Roles
  static const String rolePatient = 'patient';
  static const String roleDoctor = 'doctor';
  
  // Storage Keys
  static const String userBox = 'user_box';
  static const String diaryBox = 'diary_box';
  static const String settingsBox = 'settings_box';
  static const String chatBox = 'chat_box';
  
  static const String keyFirstTime = 'first_time';
  static const String keyUserId = 'user_id';
  static const String keyUserName = 'user_name';
  static const String keyUserEmail = 'user_email';
  static const String keyUserRole = 'user_role';
  static const String keyDoctorId = 'doctor_id';
  static const String keyLanguage = 'language';
  static const String keyThemeMode = 'theme_mode';
  
  // Notification Channels
  static const String dailyReminderChannelId = 'daily_reminder';
  static const String dailyReminderChannelName = 'تذكير يومي';
  static const String appointmentChannelId = 'appointments';
  static const String appointmentChannelName = 'المواعيد';
  static const String medicationChannelId = 'medications';
  static const String medicationChannelName = 'الأدوية';
  
  // Colors
  static const primaryColor = 0xFF6C63FF;
  static const secondaryColor = 0xFF4CAF50;
  static const accentColor = 0xFFFF6B6B;
  static const sosColor = 0xFFD32F2F;
  static const doctorColor = 0xFF2196F3;
  static const patientColor = 0xFF9C27B0;
  
  // DBT Modules
  static const List<String> dbtModules = [
    'اليقظة الذهنية',
    'تحمل الضيق',
    'تنظيم المشاعر',
    'الفعالية الشخصية',
  ];
  
  static const List<String> dbtModulesEn = [
    'Mindfulness',
    'Distress Tolerance',
    'Emotion Regulation',
    'Interpersonal Effectiveness',
  ];
}