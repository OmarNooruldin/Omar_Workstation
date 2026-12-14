import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:myproject/App3/Data/LoginResponse.dart';

class AuthApiClient {
  // Android Emulator -> host machine: http://10.0.2.2:<port>
  // Physical device on same Wi-Fi -> http://<PC-LAN-IP>:<port>
  final String baseUrl;
  final http.Client _client;

  AuthApiClient({
    this.baseUrl = 'http://10.0.2.2:5000',
    http.Client? client,
  }) : _client = client ?? http.Client();

  Future<LoginResponse> login({
    required String email,
    required String password,
  }) async {
    final uri = Uri.parse('$baseUrl/api/auth/login');

    final response = await _client.post(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'email': email.trim(),
        'password': password,
      }),
    );

    final Map<String, dynamic> decoded =
    jsonDecode(response.body) as Map<String, dynamic>;

    if (response.statusCode == 200) {
      return LoginResponse.fromJson(decoded);
    }

    return LoginResponse(
      success: false,
      message: decoded['message'] as String? ??
          'Login failed (HTTP ${response.statusCode})',
    );
  }
}