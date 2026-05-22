import 'package:dart_frog/dart_frog.dart';
import 'package:postgres/postgres.dart';

Future<Response> onRequest(RequestContext context, String id) async {
  final db = context.read<Connection>();

  if (context.request.method == HttpMethod.get) {
    try {
      final result = await db.execute(
        r'SELECT id, user_id, name, x, y, wood, gold FROM villages WHERE id = $1',
        parameters: [id],
      );

      if (result.isEmpty) {
        return Response(statusCode: 404);
      }

      final row = result.first;

      // Explicitly pull primitive fields out by column index or name map
      // This prevents JSON serialization errors from complex DB types (like TIMESTAMPTZ)
      final columnMap = row.toColumnMap();

      final responsePayload = {
        'id': columnMap['id'],
        'user_id': columnMap['user_id'],
        'name': columnMap['name'],
        'x': columnMap['x'], // double precision -> double
        'y': columnMap['y'], // double precision -> double
        'wood': columnMap['wood'],
        'gold': columnMap['gold'],
      };

      return Response.json(body: responsePayload);
    } catch (e) {
      print('SINGLE FETCH DB ERROR: $e');
      return Response.json(
        body: {'error': 'Failed to process village payload'},
        statusCode: 500,
      );
    }
  }

  return Response(statusCode: 405);
}
