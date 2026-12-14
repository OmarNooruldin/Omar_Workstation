import 'package:myproject/App3/Data/LoginResponse.dart';
import 'package:myproject/App3/Data/auth_api_client.dart';

class AuthService {

  final AuthApiClient _apiClient;
  String? _sessionToken;

  AuthService({AuthApiClient? apiClient})
      : _apiClient = apiClient ?? AuthApiClient();

  String? get sessionToken => _sessionToken;

  Future<LoginResponse> signIn({
    required String email,
    required String password,
  }) async {
    final result = await _apiClient.login(
      email: email,
      password: password,
    );

    if (result.success && result.token != null) {
      _sessionToken = result.token;
    }

    return result;
  }

  void signOut() {
    _sessionToken = null;
  }
}