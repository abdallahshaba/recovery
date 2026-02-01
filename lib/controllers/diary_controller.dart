import 'package:flutter/material.dart';
import 'package:recovery_companion/models/diary_entry_model.dart';
import 'package:recovery_companion/services/database_service.dart';
import 'package:uuid/uuid.dart';

class DiaryController extends ChangeNotifier {
  final DatabaseService _db = DatabaseService();
  List<DiaryEntryModel> _entries = [];
  bool _isLoading = false;
  
  List<DiaryEntryModel> get entries => _entries;
  bool get isLoading => _isLoading;
  
  Future<void> loadEntries() async {
    _isLoading = true;
    notifyListeners();
    
    _entries = await _db.getDiaryEntries();
    
    _isLoading = false;
    notifyListeners();
  }
  
  Future<bool> addEntry({
    required DateTime date,
    required int moodLevel,
    required int stressLevel,
    String? moodEmoji,
    required List<String> behaviors,
    String? notes,
  }) async {
    const uuid = Uuid();
    final entry = DiaryEntryModel(
      id: uuid.v4(),
      date: date,
      moodLevel: moodLevel,
      stressLevel: stressLevel,
      moodEmoji: moodEmoji,
      behaviors: behaviors,
      notes: notes,
      createdAt: DateTime.now(),
    );
    
    final success = await _db.insertDiaryEntry(entry);
    
    if (success) {
      await loadEntries();
    }
    
    return success;
  }
  
  Future<bool> updateEntry(DiaryEntryModel entry) async {
    final success = await _db.updateDiaryEntry(entry);
    
    if (success) {
      await loadEntries();
    }
    
    return success;
  }
  
  Future<bool> deleteEntry(String id) async {
    final success = await _db.deleteDiaryEntry(id);
    
    if (success) {
      await loadEntries();
    }
    
    return success;
  }
  
  DiaryEntryModel? getEntryById(String id) {
    try {
      return _entries.firstWhere((entry) => entry.id == id);
    } catch (e) {
      return null;
    }
  }
  
  List<DiaryEntryModel> getEntriesForWeek(DateTime date) {
    final startOfWeek = date.subtract(Duration(days: date.weekday - 1));
    final endOfWeek = startOfWeek.add(const Duration(days: 6));
    
    return _entries.where((entry) {
      return entry.date.isAfter(startOfWeek.subtract(const Duration(days: 1))) &&
             entry.date.isBefore(endOfWeek.add(const Duration(days: 1)));
    }).toList();
  }
  
  double getAverageMood() {
    if (_entries.isEmpty) return 0;
    return _entries.map((e) => e.moodLevel).reduce((a, b) => a + b) / _entries.length;
  }
  
  double getAverageStress() {
    if (_entries.isEmpty) return 0;
    return _entries.map((e) => e.stressLevel).reduce((a, b) => a + b) / _entries.length;
  }
}