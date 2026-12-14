

import 'package:myproject/App3/Data/AppointmentModel.dart';
import 'package:myproject/App3/Data/Appointment_Api_Client.dart';

class AppointmentService {
  final AppointmentApiClient _apiClient;

  AppointmentService({AppointmentApiClient? apiClient})
      : _apiClient = apiClient ?? AppointmentApiClient();

  Future<List<AppointmentModel>> fetchAppointments() {
    return _apiClient.getAppointments();
  }

  Future<AppointmentModel> bookAppointment({
    required String patientName,
    required String ReasonForVisit,
    required DateTime AppointmentDate,
    String Status = '',
  }) {
    final model = AppointmentModel(
      patientName: patientName.trim(),
      ReasonForVisit: ReasonForVisit.trim(),
      AppointmentDate: AppointmentDate,
      Status: Status.trim(),
    );
    return _apiClient.createAppointment(model);
  }
}