import 'package:dart_frog/dart_frog.dart';
import 'package:postgres/postgres.dart';

Future<Response> onRequest(RequestContext context) async {
  final db = context.read<Connection>();
  final userId = context.read<String>();

  // --- GET: Fetch all villages for this user ---
  if (context.request.method == HttpMethod.get) {
    try {
      final result = await db.execute(
        r'SELECT id, name, x, y, wood, gold FROM villages WHERE user_id = $1',
        parameters: [userId],
      );

      // Convert rows to a list of maps for JSON response
      final villages = result.map((row) => row.toColumnMap()).toList();

      return Response.json(body: villages);
    } catch (e) {
      return Response.json(
        body: {'error': 'Failed to fetch villages: $e'},
        statusCode: 500,
      );
    }
  }

  // --- POST: Create the first/new village ---
  if (context.request.method == HttpMethod.post) {
    final body = await context.request.json() as Map<String, dynamic>;
    final name = body['name'] as String;
    const spawnX = 2500.0;
    const spawnY = 2500.0;

    try {
      await db.execute(
        r'INSERT INTO villages (user_id, name, x, y) VALUES ($1, $2, $3, $4)',
        parameters: [userId, name, spawnX, spawnY],
      );

      return Response.json(body: {'message': 'Citadel Established'});
    } catch (e) {
      return Response.json(
        body: {'error': 'Database error: $e'},
        statusCode: 500,
      );
    }
  }

  return Response(statusCode: 405);
}
