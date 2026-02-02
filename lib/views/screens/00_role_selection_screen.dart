// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:recovery_companion/config/app_config.dart';
// import 'package:recovery_companion/config/routes_config.dart';
// import 'package:recovery_companion/config/theme_config.dart';
// import 'package:recovery_companion/controllers/language_controller.dart' ;

// class RoleSelectionScreen extends StatelessWidget {
//   const RoleSelectionScreen({super.key});

//   Future<void> _selectRole(BuildContext context, String role) async {
//     final prefs = await SharedPreferences.getInstance();
//     await prefs.setString(AppConfig.keyUserRole, role);
    
//     if (context.mounted) {
//       Navigator.pushReplacementNamed(context, RoutesConfig.onboarding);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final lang = context.watch<LanguageController>();
    
//     return Scaffold(
//       body: Container(
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//             colors: [
//               ThemeConfig.primaryColor,
//               ThemeConfig.primaryColor.withOpacity(0.7),
//             ],
//           ),
//         ),
//         child: SafeArea(
//           child: Padding(
//             padding: const EdgeInsets.all(24),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Text(
//                   lang.t('من أنت؟', 'Who are you?'),
//                   style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white),
//                   textAlign: TextAlign.center,
//                 ),
//                 const SizedBox(height: 50),
//                 _buildRoleCard(
//                   context,
//                   lang,
//                   lang.t('مريض', 'Patient'),
//                   lang.t('أبحث عن الدعم والعلاج', 'Looking for support and treatment'),
//                   Icons.person,
//                 ThemeConfig.primaryColor,
//                   AppConfig.rolePatient,
//                 ),
//                 const SizedBox(height: 20),
//                 _buildRoleCard(
//                   context,
//                   lang,
//                   lang.t('دكتور', 'Doctor'),
//                   lang.t('متخصص في العلاج السلوكي', 'DBT Specialist'),
//                   Icons.medical_services,
//                   ThemeConfig.darkSurface,
//                   AppConfig.roleDoctor,
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildRoleCard(BuildContext context, LanguageController lang, String title, String subtitle, IconData icon, Color color, String role) {
//     return Card(
//       elevation: 8,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
//       child: InkWell(
//         onTap: () => _selectRole(context, role),
//         borderRadius: BorderRadius.circular(20),
//         child: Container(
//           padding: const EdgeInsets.all(30),
//           child: Row(
//             children: [
//               CircleAvatar(
//                 radius: 35,
//                 backgroundColor: color.withOpacity(0.2),
//                 child: Icon(icon, size: 40, color: color),
//               ),
//               const SizedBox(width: 20),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(title, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: color)),
//                     const SizedBox(height: 5),
//                     Text(subtitle, style: TextStyle(fontSize: 14, color: Colors.grey.shade600)),
//                   ],
//                 ),
//               ),
//               Icon(Icons.arrow_forward_ios, color: color),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }