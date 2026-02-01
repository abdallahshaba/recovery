import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:recovery_companion/models/diary_entry_model.dart';
import 'package:recovery_companion/config/app_config.dart';

class DatabaseService {
  static Database? _database;
  
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }
  
  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), AppConfig.localDatabaseName);
    
    return await openDatabase(
      path,
      version: AppConfig.databaseVersion,
      onCreate: _onCreate,
    );
  }
  
  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE diary_entries(
        id TEXT PRIMARY KEY,
        date TEXT NOT NULL,
        moodLevel INTEGER NOT NULL,
        stressLevel INTEGER NOT NULL,
        moodEmoji TEXT,
        behaviors TEXT,
        notes TEXT,
        createdAt TEXT NOT NULL
      )
    ''');
  }
  
  Future<bool> insertDiaryEntry(DiaryEntryModel entry) async {
    try {
      final db = await database;
      await db.insert('diary_entries', entry.toMap());
      return true;
    } catch (e) {
      return false;
    }
  }
  
  Future<List<DiaryEntryModel>> getDiaryEntries() async {
    try {
      final db = await database;
      final List<Map<String, dynamic>> maps = await db.query(
        'diary_entries',
        orderBy: 'date DESC',
      );
      
      return List.generate(maps.length, (i) {
        return DiaryEntryModel.fromMap(maps[i]);
      });
    } catch (e) {
      return [];
    }
  }
  
  Future<bool> updateDiaryEntry(DiaryEntryModel entry) async {
    try {
      final db = await database;
      await db.update(
        'diary_entries',
        entry.toMap(),
        where: 'id = ?',
        whereArgs: [entry.id],
      );
      return true;
    } catch (e) {
      return false;
    }
  }
  
  Future<bool> deleteDiaryEntry(String id) async {
    try {
      final db = await database;
      await db.delete(
        'diary_entries',
        where: 'id = ?',
        whereArgs: [id],
      );
      return true;
    } catch (e) {
      return false;
    }
  }
  
  static Future<void> initialize() async {
    final service = DatabaseService();
    await service.database;
  }
}