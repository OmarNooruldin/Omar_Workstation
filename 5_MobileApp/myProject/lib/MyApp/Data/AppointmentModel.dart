class AppointmentModel {
  final int? id;
  final String patientName;
  final String ReasonForVisit;
  final DateTime AppointmentDate;
  final String Status;

  const AppointmentModel({
    this.id,
    required this.patientName,
    required this.ReasonForVisit,
    required this.AppointmentDate,
    this.Status = '',
  });

  Map<String, dynamic> toJson() {
    return {
      'patientName': patientName,
      'ReasonForVisit': ReasonForVisit,
      'AppointmentDate': AppointmentDate.toIso8601String(),
      'Status': Status,
    };
  }

  factory AppointmentModel.fromJson(Map<String, dynamic> json) {
    return AppointmentModel(
      id: json['id'] as int?,
      patientName: json['patientName'] as String? ?? '',
      ReasonForVisit: json['department'] as String? ?? '',
      AppointmentDate: DateTime.tryParse(json['appointmentDate'] as String? ?? '') ??
          DateTime.now(),
      Status: json['notes'] as String? ?? '',
    );
  }
}