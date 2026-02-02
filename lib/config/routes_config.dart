import 'package:flutter/material.dart';
import 'package:recovery_companion/views/appointments/appointments_screen.dart';
import 'package:recovery_companion/views/chat/chat_list_screen.dart';
import 'package:recovery_companion/views/chat/chat_screen.dart';
import 'package:recovery_companion/views/doctor/patient_progress_screen.dart';
import 'package:recovery_companion/views/doctor/patients_list_screen.dart';
import 'package:recovery_companion/views/goals/goals_screen.dart';
import 'package:recovery_companion/views/medications/medications_screen.dart';
import 'package:recovery_companion/views/resources/resources_screen.dart';
import 'package:recovery_companion/views/screens/00_language_selection_screen.dart';
import 'package:recovery_companion/views/screens/00_role_selection_screen.dart';
import 'package:recovery_companion/views/screens/01_splash_screen.dart';
import 'package:recovery_companion/views/screens/02_onboarding_screen.dart';
import 'package:recovery_companion/views/screens/auth/03_login_screen.dart';
import 'package:recovery_companion/views/screens/auth/04_register_screen.dart';
import 'package:recovery_companion/views/screens/auth/05_forgot_password_screen.dart';
import 'package:recovery_companion/views/screens/06_main_screen.dart';
import 'package:recovery_companion/views/screens/home/07_home_screen.dart';
import 'package:recovery_companion/views/screens/home/08_dashboard_screen.dart';
import 'package:recovery_companion/views/screens/diary/09_diary_screen.dart';
import 'package:recovery_companion/views/screens/diary/10_add_diary_screen.dart';
import 'package:recovery_companion/views/screens/diary/12_diary_detail_screen.dart';
import 'package:recovery_companion/views/screens/skills/13_skills_library_screen.dart';
import 'package:recovery_companion/views/screens/skills/14_mindfulness_screen.dart';
import 'package:recovery_companion/views/screens/skills/15_distress_tolerance_screen.dart';
import 'package:recovery_companion/views/screens/skills/16_emotion_regulation_screen.dart';
import 'package:recovery_companion/views/screens/skills/17_interpersonal_screen.dart';
import 'package:recovery_companion/views/screens/skills/18_skill_detail_screen.dart';
import 'package:recovery_companion/views/screens/skills/19_skill_practice_screen.dart';
import 'package:recovery_companion/views/screens/sos/20_sos_screen.dart';
import 'package:recovery_companion/views/screens/sos/21_crisis_guide_screen.dart';
import 'package:recovery_companion/views/screens/sos/22_breathing_exercise_screen.dart';
import 'package:recovery_companion/views/screens/sos/23_grounding_exercise_screen.dart';
import 'package:recovery_companion/views/screens/sos/24_tipp_skills_screen.dart';
import 'package:recovery_companion/views/screens/reports/25_reports_screen.dart';
import 'package:recovery_companion/views/screens/reports/26_weekly_report_screen.dart';
import 'package:recovery_companion/views/screens/reports/27_mood_chart_screen.dart';
import 'package:recovery_companion/views/screens/reports/28_progress_screen.dart';
import 'package:recovery_companion/views/screens/reports/29_export_pdf_screen.dart';
import 'package:recovery_companion/views/screens/profile/30_profile_screen.dart';
import 'package:recovery_companion/views/screens/profile/33_notifications_screen.dart';
import 'package:recovery_companion/views/screens/profile/34_theme_screen.dart';
import 'package:recovery_companion/views/screens/profile/35_about_screen.dart';

import 'package:recovery_companion/views/treatment/treatment_plan_screen.dart';

class RoutesConfig {
  // Auth & Onboarding Routes
  static const String splash = '/';
  static const String languageSelection = '/language-selection';
  static const String roleSelection = '/role-selection';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String register = '/register';
  static const String forgotPassword = '/forgot-password';
  
  // Main Routes
  static const String main = '/main';
  static const String home = '/home';
  static const String dashboard = '/dashboard';
  
  // Diary Routes
  static const String diary = '/diary';
  static const String addDiary = '/add-diary';
  static const String editDiary = '/edit-diary';
  static const String diaryDetail = '/diary-detail';
  
  // Skills Routes
  static const String skillsLibrary = '/skills-library';
  static const String mindfulness = '/mindfulness';
  static const String distressTolerance = '/distress-tolerance';
  static const String emotionRegulation = '/emotion-regulation';
  static const String interpersonal = '/interpersonal';
  static const String skillDetail = '/skill-detail';
  static const String skillPractice = '/skill-practice';
  
  // SOS Routes
  static const String sos = '/sos';
  static const String crisisGuide = '/crisis-guide';
  static const String breathingExercise = '/breathing-exercise';
  static const String groundingExercise = '/grounding-exercise';
  static const String tippSkills = '/tipp-skills';
  
  // Reports Routes
  static const String reports = '/reports';
  static const String weeklyReport = '/weekly-report';
  static const String moodChart = '/mood-chart';
  static const String progress = '/progress';
  static const String exportPdf = '/export-pdf';
  
  // Profile Routes
  static const String profile = '/profile';
  static const String editProfile = '/edit-profile';
  static const String settings = '/settings';
  static const String notifications = '/notifications';
  static const String theme = '/theme';
  static const String about = '/about';
  
  // New Feature Routes
  static const String chatList = '/chat-list';
  static const String chat = '/chat';
  static const String appointments = '/appointments';
  static const String medications = '/medications';
  static const String goals = '/goals';
  static const String resources = '/resources';
  static const String patientsList = '/patients-list';
  static const String patientProgress = '/patient-progress';
  static const String treatmentPlan = '/treatment-plan';
  
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      // Auth & Onboarding
      case splash:
        return _buildRoute(const SplashScreen());
      case languageSelection:
        return _buildRoute(const LanguageSelectionScreen());
      // case roleSelection:
      //   return _buildRoute(const RoleSelectionScreen());
      case onboarding:
        return _buildRoute(const OnboardingScreen());
      case login:
        return _buildRoute(const LoginScreen());
      case register:
        return _buildRoute(const RegisterScreen());
      case forgotPassword:
        return _buildRoute(const ForgotPasswordScreen());
        
      // Main
      case main:
        return _buildRoute(const MainScreen());
      case home:
        return _buildRoute(const HomeScreen());
      case dashboard:
        return _buildRoute(const DashboardScreen());
        
      // Diary
      case diary:
        return _buildRoute(const DiaryScreen());
      case addDiary:
        return _buildRoute(const AddDiaryScreen());
      // case editDiary:
      //   final args = settings.arguments as Map<String, dynamic>?;
      //   return _buildRoute(EditDiaryScreen(diaryId: args?['diaryId'] ?? ''));
      case diaryDetail:
        final args = settings.arguments as Map<String, dynamic>?;
        return _buildRoute(DiaryDetailScreen(diaryId: args?['diaryId'] ?? ''));
        
      // Skills
      case skillsLibrary:
        return _buildRoute(const SkillsLibraryScreen());
      case mindfulness:
        return _buildRoute(const MindfulnessScreen());
      case distressTolerance:
        return _buildRoute(const DistressToleranceScreen());
      case emotionRegulation:
        return _buildRoute(const EmotionRegulationScreen());
      case interpersonal:
        return _buildRoute(const InterpersonalScreen());
      case skillDetail:
        final args = settings.arguments as Map<String, dynamic>?;
        return _buildRoute(SkillDetailScreen(skillId: args?['skillId'] ?? ''));
      case skillPractice:
        final args = settings.arguments as Map<String, dynamic>?;
        return _buildRoute(SkillPracticeScreen(skillId: args?['skillId'] ?? ''));
        
      // SOS
      case sos:
        return _buildRoute(const SOSScreen());
      case crisisGuide:
        return _buildRoute(const CrisisGuideScreen());
      case breathingExercise:
        return _buildRoute(const BreathingExerciseScreen());
      case groundingExercise:
        return _buildRoute(const GroundingExerciseScreen());
      case tippSkills:
        return _buildRoute(const TippSkillsScreen());
        
      // Reports
      case reports:
        return _buildRoute(const ReportsScreen());
      case weeklyReport:
        return _buildRoute(const WeeklyReportScreen());
      case moodChart:
        return _buildRoute(const MoodChartScreen());
      case progress:
        return _buildRoute(const ProgressScreen());
      case exportPdf:
        return _buildRoute(const ExportPdfScreen());
        
      // Profile
      case profile:
        return _buildRoute(const ProfileScreen());
      case editProfile:
      //   return _buildRoute(const EditProfileScreen());
      // case settings:
      //   return _buildRoute(const SettingsScreen());
      case notifications:
        return _buildRoute(const NotificationsScreen());
      case theme:
        return _buildRoute(const ThemeScreen());
      case about:
        return _buildRoute(const AboutScreen());
        
      // New Features
      case chatList:
        return _buildRoute(const ChatListScreen());
      case chat:
        final args = settings.arguments as Map<String, dynamic>?;
        return _buildRoute(ChatScreen(
          doctorId: args?['doctorId'] ?? '',
          doctorName: args?['doctorName'] ?? '',
        ));
      case appointments:
        return _buildRoute(const AppointmentsScreen());
      case medications:
        return _buildRoute(const MedicationsScreen());
      case goals:
        return _buildRoute(const GoalsScreen());
      case resources:
        return _buildRoute(const ResourcesScreen());
      case patientsList:
        return _buildRoute(const PatientsListScreen());
      case patientProgress:
        final args = settings.arguments as Map<String, dynamic>?;
        return _buildRoute(PatientProgressScreen(patientId: args?['patientId'] ?? ''));
      case treatmentPlan:
        return _buildRoute(const TreatmentPlanScreen());
        
      default:
        return _buildRoute(const SplashScreen());
    }
  }
  
  static MaterialPageRoute _buildRoute(Widget screen) {
    return MaterialPageRoute(builder: (_) => screen);
  }
}