class SkillModel {
  final String id;
  final String title;
  final String module;
  final String description;
  final List<String> steps;
  final bool isFavorite;
  
  SkillModel({
    required this.id,
    required this.title,
    required this.module,
    required this.description,
    required this.steps,
    this.isFavorite = false,
  });
  
  SkillModel copyWith({bool? isFavorite}) {
    return SkillModel(
      id: id,
      title: title,
      module: module,
      description: description,
      steps: steps,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}