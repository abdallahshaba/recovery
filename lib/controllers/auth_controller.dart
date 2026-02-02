import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:recovery_companion/config/app_config.dart';
import 'package:recovery_companion/models/user_model.dart';
import 'package:uuid/uuid.dart';

class AuthController extends ChangeNotifier {
  UserModel? _currentUser;
  bool _isLoggedIn = false;
  bool _isLoading = false;
  String _userRole = AppConfig.rolePatient; // أضف هذا السطر
  
  UserModel? get currentUser => _currentUser;
  bool get isLoggedIn => _isLoggedIn;
  bool get isLoading => _isLoading;
  String get userRole => _userRole; // أضف هذا السطر
  bool get isDoctor => _userRole == AppConfig.roleDoctor; // أضف هذا السطر
  
 Future<void> checkLoginStatus() async {
    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getString(AppConfig.keyUserId);
    _userRole = prefs.getString(AppConfig.keyUserRole) ?? AppConfig.rolePatient; // أضف هذا السطر
    
    if (userId != null) {
      final userName = prefs.getString(AppConfig.keyUserName) ?? '';
      final userEmail = prefs.getString(AppConfig.keyUserEmail) ?? '';
      
      _currentUser = UserModel(
        id: userId,
        name: userName,
        email: userEmail,
        createdAt: DateTime.now(),
      );
      _isLoggedIn = true;
      notifyListeners();
    }
  }
  
  Future<bool> login(String email, String password) async {
    _isLoading = true;
    notifyListeners();
    
    await Future.delayed(const Duration(seconds: 1));
    
    final prefs = await SharedPreferences.getInstance();
    const uuid = Uuid();
    final userId = uuid.v4();
    
    _currentUser = UserModel(
      id: userId,
      name: 'مستخدم تجريبي',
      email: email,
      createdAt: DateTime.now(),
    );
    
    await prefs.setString(AppConfig.keyUserId, userId);
    await prefs.setString(AppConfig.keyUserName, 'مستخدم تجريبي');
    await prefs.setString(AppConfig.keyUserEmail, email);
    
    _isLoggedIn = true;
    _isLoading = false;
    notifyListeners();
    
    return true;
  }
  
  Future<bool> register(String name, String email, String password) async {
    _isLoading = true;
    notifyListeners();
    
    await Future.delayed(const Duration(seconds: 1));
    
    final prefs = await SharedPreferences.getInstance();
    const uuid = Uuid();
    final userId = uuid.v4();
    
    _currentUser = UserModel(
      id: userId,
      name: name,
      email: email,
      createdAt: DateTime.now(),
    );
    
    await prefs.setString(AppConfig.keyUserId, userId);
    await prefs.setString(AppConfig.keyUserName, name);
    await prefs.setString(AppConfig.keyUserEmail, email);
    
    _isLoggedIn = true;
    _isLoading = false;
    notifyListeners();
    
    return true;
  }
  
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    
    _currentUser = null;
    _isLoggedIn = false;
    notifyListeners();
  }
  
  Future<bool> updateProfile(String name, String? phone) async {
    if (_currentUser == null) return false;
    
    _isLoading = true;
    notifyListeners();
    
    await Future.delayed(const Duration(milliseconds: 500));
    
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(AppConfig.keyUserName, name);
    
    _currentUser = UserModel(
      id: _currentUser!.id,
      name: name,
      email: _currentUser!.email,
      phone: phone,
      createdAt: _currentUser!.createdAt,
    );
    
    _isLoading = false;
    notifyListeners();
    
    return true;
  }
}