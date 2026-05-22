import 'package:postgres/postgres.dart';

class Db {
  static Connection? _connection;

  static Future<Connection> get connection async {
    if (_connection == null || !_connection!.isOpen) {
      _connection = await Connection.open(
        Endpoint(
          host: 'localhost',
          database: 'citadel_db',
          username: 'arch', // Your Linux/Postgres role
          password: 'your_password',
        ),
        settings: const ConnectionSettings(sslMode: SslMode.disable),
      );
    }
    return _connection!;
  }
}
