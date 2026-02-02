class MedicationModel {
  final String id;
  final String name;
  final String dosage;
  final List<String> times; // e.g., ['08:00', '20:00']
  final String frequency; // daily, weekly
  final DateTime startDate;
  final DateTime? endDate;
  final String? notes;

  MedicationModel({
    required this.id,
    required this.name,
    required this.dosage,
    required this.times,
    this.frequency = 'daily',
    required this.startDate,
    this.endDate,
    this.notes,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'dosage': dosage,
      'times': times.join(','),
      'frequency': frequency,
      'startDate': startDate.toIso8601String(),
      'endDate': endDate?.toIso8601String(),
      'notes': notes,
    };
  }

  factory MedicationModel.fromMap(Map<String, dynamic> map) {
    return MedicationModel(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      dosage: map['dosage'] ?? '',
      times: (map['times'] as String).split(','),
      frequency: map['frequency'] ?? 'daily',
      startDate: DateTime.parse(map['startDate']),
      endDate: map['endDate'] != null ? DateTime.parse(map['endDate']) : null,
      notes: map['notes'],
    );
  }
}