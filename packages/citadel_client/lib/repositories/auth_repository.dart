import 'package:dio/dio.dart';
import 'package:citadel_shared/models/user.dart';

class AuthResponse {
  final User user;
  final String token;

  AuthResponse({required this.user, required this.token});
}

class AuthRepository {
  final Dio _dio;

  // 1. Convert this to a static backing field
  static String? _currentToken;

  AuthRepository(this._dio);

  // 2. Convert this to a static method
  static String? getCurrentToken() => _currentToken;

  Future<AuthResponse?> login(String username, String password) async {
    try {
      final response = await _dio.post(
        '/auth/login',
        data: {'username': username, 'password': password},
      );

      if (response.statusCode == 200) {
        final data = response.data as Map<String, dynamic>;
        final token = data['token'] as String;

        // 3. Store statically
        _currentToken = token;

        return AuthResponse(
          token: token,
          user: User(
            id: data['userId'] as String,
            username: username,
            email: data['email'] ?? '',
          ),
        );
      }
    } catch (e) {
      print('Login Error: $e');
    }
    return null;
  }

  Future<AuthResponse?> register(
    String username,
    String email,
    String password,
  ) async {
    try {
      final response = await _dio.post(
        '/auth/register',
        data: {'username': username, 'email': email, 'password': password},
      );

      if (response.statusCode == 201) {
        final data = response.data as Map<String, dynamic>;
        final token = data['token'] as String;

        // 4. Store statically
        _currentToken = token;

        return AuthResponse(
          token: token,
          user: User(
            id: data['userId'] as String,
            username: username,
            email: email,
          ),
        );
      }
    } catch (e) {
      print('Registration Error: $e');
    }
    return null;
  }
}
