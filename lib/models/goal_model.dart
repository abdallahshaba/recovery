class GoalModel {
  final String id;
  final String title;
  final String description;
  final DateTime targetDate;
  final bool isCompleted;
  final int progress; // 0-100
  final DateTime createdAt;

  GoalModel({
    required this.id,
    required this.title,
    required this.description,
    required this.targetDate,
    this.isCompleted = false,
    this.progress = 0,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'targetDate': targetDate.toIso8601String(),
      'isCompleted': isCompleted ? 1 : 0,
      'progress': progress,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory GoalModel.fromMap(Map<String, dynamic> map) {
    return GoalModel(
      id: map['id'] ?? '',
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      targetDate: DateTime.parse(map['targetDate']),
      isCompleted: map['isCompleted'] == 1,
      progress: map['progress'] ?? 0,
      createdAt: DateTime.parse(map['createdAt']),
    );
  }
}