import 'package:dart_frog/dart_frog.dart';
import 'package:dart_jsonwebtoken/dart_jsonwebtoken.dart';
import 'package:citadel_server/db.dart'; // Ensure this matches your file name

Future<Response> onRequest(RequestContext context) async {
  if (context.request.method != HttpMethod.post) {
    return Response(statusCode: 405);
  }

  final body = await context.request.json() as Map<String, dynamic>;
  final username = body['username'] as String;
  final password = body['password'] as String;

  // 1. Get the connection from your Db helper
  final conn = await Db.connection;

  // 2. Look up the user
  final result = await conn.execute(
    'SELECT id, password_hash FROM users WHERE username = \$1',
    parameters: [username],
  );

  if (result.isEmpty) {
    return Response.json(body: {'error': 'User not found'}, statusCode: 401);
  }

  final userId = result.first[0] as String;
  final storedHash = result.first[1] as String;

  // 3. Simple password check (In prod, use: bcrypt.checkPassword(password, storedHash))
  if (password != storedHash) {
    return Response.json(
      body: {'error': 'Invalid credentials'},
      statusCode: 401,
    );
  }

  // 4. Generate the JWT
  final jwt = JWT({'userId': userId, 'username': username});

  // Use a secure key (In prod, move this to an environment variable)
  final token = jwt.sign(SecretKey('citadel_secret_2026_key'));

  return Response.json(body: {'token': token, 'userId': userId});
}
