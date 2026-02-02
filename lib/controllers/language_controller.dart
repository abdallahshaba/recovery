import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:recovery_companion/config/app_config.dart';

class LanguageController extends ChangeNotifier {
  Locale _locale = const Locale('ar');
  
  Locale get locale => _locale;
  bool get isArabic => _locale.languageCode == 'ar';
  
  LanguageController() {
    _loadLanguage();
  }
  
  Future<void> _loadLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    final languageCode = prefs.getString(AppConfig.keyLanguage) ?? 'ar';
    _locale = Locale(languageCode);
    notifyListeners();
  }
  
  Future<void> changeLanguage(String languageCode) async {
    _locale = Locale(languageCode);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(AppConfig.keyLanguage, languageCode);
    notifyListeners();
  }
  
  String translate(String keyAr, String keyEn) {
    return isArabic ? keyAr : keyEn;
  }
}