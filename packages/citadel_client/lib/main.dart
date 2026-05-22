import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'providers/auth_provider.dart'; // Import your authProvider
import 'ui/screens/dashboard_screen.dart';
import 'ui/screens/auth_screen.dart'; // You'll create this for Login/Register

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  SystemChrome.setPreferredOrientations([
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);

  runApp(ProviderScope(child: const CitadelApp()));
}

// 1. Changed to ConsumerWidget to access 'ref'
class CitadelApp extends ConsumerWidget {
  const CitadelApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 2. Watch the authentication state
    final authState = ref.watch(authProvider);

    return MaterialApp(
      title: 'Project Citadel',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.brown,
        scaffoldBackgroundColor: const Color(0xFF2E2E2E),
        textTheme: const TextTheme(
          bodyMedium: TextStyle(
            color: Colors.white, // Changed to white for dark theme readability
            fontWeight: FontWeight.bold,
            fontSize: 12,
          ),
        ),
      ),

      // 3. The Gatekeeper Logic
      home: authState.when(
        data: (user) {
          if (user != null) {
            return const DashboardScreen();
          }
          return const AuthScreen(); // Show Login/Register if no user
        },
        loading: () => const Scaffold(
          body: Center(child: CircularProgressIndicator(color: Colors.brown)),
        ),
        error: (err, stack) => AuthScreen(error: err.toString()),
      ),
    );
  }
}
