class AppConfig {
  static const String appName = 'رفيق التعافي';
  static const String appVersion = '1.0.0';
  
  static const String localDatabaseName = 'recovery_companion.db';
  static const int databaseVersion = 1;
  
  static const String userBox = 'user_box';
  static const String diaryBox = 'diary_box';
  static const String settingsBox = 'settings_box';
  
  static const String keyFirstTime = 'first_time';
  static const String keyUserId = 'user_id';
  static const String keyUserName = 'user_name';
  static const String keyUserEmail = 'user_email';
  static const String keyThemeMode = 'theme_mode';
  
  static const String dailyReminderChannelId = 'daily_reminder';
  static const String dailyReminderChannelName = 'تذكير يومي';
  
  static const primaryColor = 0xFF6C63FF;
  static const secondaryColor = 0xFF4CAF50;
  static const accentColor = 0xFFFF6B6B;
  static const sosColor = 0xFFD32F2F;
  
  static const List<String> dbtModules = [
    'اليقظة الذهنية',
    'تحمل الضيق',
    'تنظيم المشاعر',
    'الفعالية الشخصية',
  ];
}