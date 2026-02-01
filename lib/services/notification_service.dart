// import 'package:timezone/timezone.dart' as tz;
// import 'package:recovery_companion/config/app_config.dart';

// class NotificationService {
//   static final FlutterLocalNotificationsPlugin _notifications =
//       FlutterLocalNotificationsPlugin();
  
//   static Future<void> initialize() async {
//     const AndroidInitializationSettings androidSettings =
//         AndroidInitializationSettings('@mipmap/ic_launcher');
    
//     const InitializationSettings settings = InitializationSettings(
//       android: androidSettings,
//     );
    
//     await _notifications.initialize(settings);
//   }
  
//   static Future<void> scheduleDailyReminder({
//     required int hour,
//     required int minute,
//   }) async {
//     await _notifications.zonedSchedule(
//       0,
//       'تذكير يومي',
//       'لا تنسى تسجيل يومياتك اليوم 📝',
//       _nextInstanceOfTime(hour, minute),
//       const NotificationDetails(
//         android: AndroidNotificationDetails(
//           AppConfig.dailyReminderChannelId,
//           AppConfig.dailyReminderChannelName,
//           importance: Importance.high,
//           priority: Priority.high,
//         ),
//       ),
//       androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
//       uiLocalNotificationDateInterpretation:
//           UILocalNotificationDateInterpretation.absoluteTime,
//       matchDateTimeComponents: DateTimeComponents.time,
//     );
//   }
  
//   static tz.TZDateTime _nextInstanceOfTime(int hour, int minute) {
//     final now = tz.TZDateTime.now(tz.local);
//     var scheduledDate = tz.TZDateTime(
//       tz.local,
//       now.year,
//       now.month,
//       now.day,
//       hour,
//       minute,
//     );
    
//     if (scheduledDate.isBefore(now)) {
//       scheduledDate = scheduledDate.add(const Duration(days: 1));
//     }
    
//     return scheduledDate;
//   }
  
//   static Future<void> cancelAllNotifications() async {
//     await _notifications.cancelAll();
//   }
// }