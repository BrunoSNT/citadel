import 'package:flutter/material.dart';

class FleetView extends StatelessWidget {
  const FleetView({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF0D1117),
      padding: const EdgeInsets.all(40),
      child: Row(
        children: [
          // Fleet List
          Expanded(
            flex: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "ACTIVE FLEET",
                  style: TextStyle(color: Colors.cyanAccent, fontSize: 24),
                ),
                const SizedBox(height: 20),
                _unitTile("Viper-Class Interceptor", 12),
                _unitTile("Titan Dreadnought", 1),
              ],
            ),
          ),
          // Recruitment/Build Area
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(color: Colors.white.withOpacity(0.05)),
              child: const Center(
                child: Text(
                  "SHIPYARD OFFLINE\nEstablish Link to start production",
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _unitTile(String name, int count) {
    return ListTile(
      leading: const Icon(Icons.rocket, color: Colors.cyanAccent),
      title: Text(name, style: const TextStyle(color: Colors.white)),
      trailing: Text(
        "x$count",
        style: const TextStyle(
          color: Colors.cyanAccent,
          fontFamily: 'monospace',
        ),
      ),
    );
  }
}
