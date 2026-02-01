class DiaryEntryModel {
  final String id;
  final DateTime date;
  final int moodLevel;
  final int stressLevel;
  final String? moodEmoji;
  final List<String> behaviors;
  final String? notes;
  final DateTime createdAt;
  
  DiaryEntryModel({
    required this.id,
    required this.date,
    required this.moodLevel,
    required this.stressLevel,
    this.moodEmoji,
    required this.behaviors,
    this.notes,
    required this.createdAt,
  });
  
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'date': date.toIso8601String(),
      'moodLevel': moodLevel,
      'stressLevel': stressLevel,
      'moodEmoji': moodEmoji,
      'behaviors': behaviors.join(','),
      'notes': notes,
      'createdAt': createdAt.toIso8601String(),
    };
  }
  
  factory DiaryEntryModel.fromMap(Map<String, dynamic> map) {
    return DiaryEntryModel(
      id: map['id'] ?? '',
      date: DateTime.parse(map['date']),
      moodLevel: map['moodLevel'] ?? 5,
      stressLevel: map['stressLevel'] ?? 5,
      moodEmoji: map['moodEmoji'],
      behaviors: (map['behaviors'] as String).split(',').where((e) => e.isNotEmpty).toList(),
      notes: map['notes'],
      createdAt: DateTime.parse(map['createdAt']),
    );
  }
}