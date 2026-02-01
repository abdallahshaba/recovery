import 'package:flutter/material.dart';
import 'package:recovery_companion/models/skill_model.dart';
import 'package:recovery_companion/data/skills_data.dart';

class SkillsController extends ChangeNotifier {
  List<SkillModel> _allSkills = [];
  List<SkillModel> _favoriteSkills = [];
  bool _isLoading = false;
  
  List<SkillModel> get allSkills => _allSkills;
  List<SkillModel> get favoriteSkills => _favoriteSkills;
  bool get isLoading => _isLoading;
  
  SkillsController() {
    loadSkills();
  }
  
  Future<void> loadSkills() async {
    _isLoading = true;
    notifyListeners();
    
    await Future.delayed(const Duration(milliseconds: 500));
    _allSkills = SkillsData.getAllSkills();
    _updateFavorites();
    
    _isLoading = false;
    notifyListeners();
  }
  
  void _updateFavorites() {
    _favoriteSkills = _allSkills.where((skill) => skill.isFavorite).toList();
  }
  
  List<SkillModel> getSkillsByModule(String module) {
    return _allSkills.where((skill) => skill.module == module).toList();
  }
  
  SkillModel? getSkillById(String id) {
    try {
      return _allSkills.firstWhere((skill) => skill.id == id);
    } catch (e) {
      return null;
    }
  }
  
  void toggleFavorite(String skillId) {
    final index = _allSkills.indexWhere((skill) => skill.id == skillId);
    if (index != -1) {
      _allSkills[index] = _allSkills[index].copyWith(
        isFavorite: !_allSkills[index].isFavorite,
      );
      _updateFavorites();
      notifyListeners();
    }
  }
}