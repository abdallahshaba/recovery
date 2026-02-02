class AppointmentModel {
  final String id;
  final String patientId;
  final String doctorId;
  final DateTime dateTime;
  final String status; // scheduled, completed, cancelled
  final String? notes;
  final int duration; // in minutes

  AppointmentModel({
    required this.id,
    required this.patientId,
    required this.doctorId,
    required this.dateTime,
    this.status = 'scheduled',
    this.notes,
    this.duration = 60,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'patientId': patientId,
      'doctorId': doctorId,
      'dateTime': dateTime.toIso8601String(),
      'status': status,
      'notes': notes,
      'duration': duration,
    };
  }

  factory AppointmentModel.fromMap(Map<String, dynamic> map) {
    return AppointmentModel(
      id: map['id'] ?? '',
      patientId: map['patientId'] ?? '',
      doctorId: map['doctorId'] ?? '',
      dateTime: DateTime.parse(map['dateTime']),
      status: map['status'] ?? 'scheduled',
      notes: map['notes'],
      duration: map['duration'] ?? 60,
    );
  }
}