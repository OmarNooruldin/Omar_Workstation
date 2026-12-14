import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:myproject/App3/Data/AppointmentModel.dart';


class AppointmentApiClient {
  // Use http://10.0.2.2:<port> on Android Emulator
  // Use http://<PC-LAN-IP>:<port> on a physical device over Wi-Fi
  final String baseUrl;
  final http.Client _client;

  AppointmentApiClient({
    this.baseUrl = 'http://10.0.2.2:5000',
    http.Client? client,
  }) : _client = client ?? http.Client();

  Future<List<AppointmentModel>> getAppointments() async {
    final response = await _client.get(Uri.parse('$baseUrl/api/appointments'));

    if (response.statusCode != 200) {
      throw Exception('Failed to load appointments (${response.statusCode})');
    }

    final List<dynamic> decoded = jsonDecode(response.body) as List<dynamic>;
    return decoded
        .map((item) => AppointmentModel.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<AppointmentModel> createAppointment(AppointmentModel appointment) async {
    final response = await _client.post(
      Uri.parse('$baseUrl/api/appointments'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(appointment.toJson()),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return AppointmentModel.fromJson(
        jsonDecode(response.body) as Map<String, dynamic>,
      );
    }

    final Map<String, dynamic> errorBody =
    jsonDecode(response.body) as Map<String, dynamic>;
    throw Exception(errorBody['message'] ?? 'Failed to book appointment');
  }
}