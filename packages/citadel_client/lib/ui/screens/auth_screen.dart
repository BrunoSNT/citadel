import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/auth_provider.dart';

class AuthScreen extends StatefulWidget {
  final String? error;
  const AuthScreen({super.key, this.error});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  bool isLogin = true;
  final _usernameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  void _toggleMode() {
    setState(() => isLogin = !isLogin);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          // Left Side: Medieval Art / Branding
          Expanded(
            flex: 1,
            child: Container(
              color: Colors.black,
              child: const Center(
                child: Text(
                  "PROJECT\nCITADEL",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Serif',
                    fontSize: 48,
                    color: Color(0xFFC0C0C0), // Silver
                    letterSpacing: 4,
                  ),
                ),
              ),
            ),
          ),

          // Right Side: The Form
          Expanded(
            flex: 1,
            child: Container(
              decoration: const BoxDecoration(
                color: Color(0xFF3E2723), // Deep brown/wood color
                border: Border(
                  left: BorderSide(color: Colors.black54, width: 4),
                ),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: Consumer(
                builder: (context, ref, child) {
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        isLogin ? "PROVE YOUR IDENTITY" : "FOUND A NEW KINGDOM",
                        style: const TextStyle(
                          fontSize: 18,
                          color: Color(0xFFF4E4BC),
                        ),
                      ),
                      const SizedBox(height: 20),

                      _CitadelTextField(
                        controller: _usernameController,
                        label: "Username",
                      ),
                      if (!isLogin) ...[
                        const SizedBox(height: 10),
                        _CitadelTextField(
                          controller: _emailController,
                          label: "Email",
                        ),
                      ],
                      const SizedBox(height: 10),
                      _CitadelTextField(
                        controller: _passwordController,
                        label: "Password",
                        obscure: true,
                      ),

                      const SizedBox(height: 30),

                      // Action Button
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF8B0000), // Dark Red
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 50,
                            vertical: 15,
                          ),
                        ),
                        onPressed: () {
                          final notifier = ref.read(authProvider.notifier);
                          if (isLogin) {
                            notifier.login(
                              _usernameController.text,
                              _passwordController.text,
                            );
                          } else {
                            notifier.register(
                              _usernameController.text,
                              _emailController.text,
                              _passwordController.text,
                            );
                          }
                        },
                        child: Text(isLogin ? "LOGIN" : "REGISTER"),
                      ),

                      TextButton(
                        onPressed: _toggleMode,
                        child: Text(
                          isLogin
                              ? "Need an account? Register"
                              : "Already a Lord? Login",
                          style: const TextStyle(color: Colors.grey),
                        ),
                      ),

                      if (widget.error != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 10),
                          child: Text(
                            widget.error!,
                            style: const TextStyle(color: Colors.red),
                          ),
                        ),
                    ],
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CitadelTextField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final bool obscure;

  const _CitadelTextField({
    required this.controller,
    required this.label,
    this.obscure = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Color(0xFFF4E4BC)),
        filled: true,
        fillColor: Colors.black26,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(0)),
      ),
    );
  }
}
