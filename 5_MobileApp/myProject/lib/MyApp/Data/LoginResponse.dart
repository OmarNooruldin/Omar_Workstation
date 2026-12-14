class LoginResponse {
  final bool success;
  final String message;
  final String? token;

  const LoginResponse({
    required this.success,
    required this.message,
    this.token,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      success: json['success'] as bool? ?? false,
      message: json['message'] as String? ?? 'Unknown response',
      token: json['token'] as String?,
    );
  }
}