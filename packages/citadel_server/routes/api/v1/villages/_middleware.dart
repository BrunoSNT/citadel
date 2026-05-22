import 'package:dart_frog/dart_frog.dart';
import 'package:dart_jsonwebtoken/dart_jsonwebtoken.dart';

Handler middleware(Handler handler) {
  return (context) async {
    final authHeader = context.request.headers['Authorization'];

    if (authHeader == null || !authHeader.startsWith('Bearer ')) {
      return Response(statusCode: 401);
    }

    final token = authHeader.substring(7);

    try {
      final jwt = JWT.verify(token, SecretKey('citadel_secret_2026_key'));
      final payload = jwt.payload as Map<String, dynamic>;
      final userId = payload['userId'] as String;

      // Only provide the userId here, the db is already provided by main.dart
      return await handler(context.provide<String>(() => userId));
    } catch (e) {
      return Response(statusCode: 401);
    }
  };
}
