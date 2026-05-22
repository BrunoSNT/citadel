import 'package:dart_frog/dart_frog.dart';
import 'package:postgres/postgres.dart'; // Use Connection type
import 'package:dart_jsonwebtoken/dart_jsonwebtoken.dart';

Future<Response> onRequest(RequestContext context) async {
  if (context.request.method != HttpMethod.post) {
    return Response(statusCode: 405);
  }

  // 1. Get the shared DB connection from main.dart via context
  final conn = context.read<Connection>();

  final body = await context.request.json() as Map<String, dynamic>;
  final username = body['username'] as String;
  final email = body['email'] as String;
  final password = body['password'] as String;

  try {
    return await conn.runTx((session) async {
      // 2. Create User
      final userResult = await session.execute(
        r'INSERT INTO users (username, email, password_hash) VALUES ($1, $2, $3) RETURNING id',
        parameters: [username, email, password],
      );

      final userId = userResult.first[0] as String;

      // 3. Create Initial Village - Now with explicit coordinates!
      // This prevents the NOT NULL constraint violation you saw
      const spawnX = 2500.0;
      const spawnY = 2500.0;

      await session.execute(
        r'INSERT INTO villages (user_id, name, x, y) VALUES ($1, $2, $3, $4)',
        parameters: [userId, "$username's Citadel", spawnX, spawnY],
      );

      // 4. Generate Session
      final jwt = JWT({'userId': userId, 'username': username});
      final token = jwt.sign(SecretKey('citadel_secret_2026_key'));

      return Response.json(
        statusCode: 201,
        body: {'token': token, 'userId': userId},
      );
    });
  } catch (e) {
    return Response.json(
      body: {'error': 'Registration failed: ${e.toString()}'},
      statusCode: 400,
    );
  }
}
