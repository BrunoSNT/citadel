import 'dart:io';
import 'package:dart_frog/dart_frog.dart';
import 'package:postgres/postgres.dart';

// Declare it as a late variable so it can be accessed by the provider
late final Connection db;

Future<HttpServer> run(
  Handler handler,
  InternetAddress address,
  int port,
) async {
  // 1. Initialize the database connection inside the async run function
  db = await Connection.open(
    Endpoint(
      host: 'localhost',
      database: 'citadel_db',
      username: 'arch',
      password: 'change_it_later', // Add your password if necessary
    ),
    settings: const ConnectionSettings(sslMode: SslMode.disable),
  );

  // 2. Inject the database into the entire application context
  final handlerWithDb = handler.use(provider<Connection>((context) => db));

  return serve(handlerWithDb, address, port);
}
