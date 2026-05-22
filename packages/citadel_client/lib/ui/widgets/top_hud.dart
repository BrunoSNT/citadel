import 'package:citadel_client/providers/auth_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:citadel_client/providers/auth_provider.dart';

class TopHUD extends ConsumerWidget {
  final int currentIndex;
  final Function(int) onTabChanged;

  const TopHUD({
    super.key,
    required this.currentIndex,
    required this.onTabChanged,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      height: 90,
      decoration: const BoxDecoration(
        color: Color(0xFF0A0A0A), // Deep Space Black
        border: Border(bottom: BorderSide(color: Colors.cyan, width: 1)),
      ),
      child: Row(
        children: [
          const SizedBox(width: 20),
          // Dynamic Resource Counter (Placeholder for now)
          const Text(
            "CREDITS: 4.4M",
            style: TextStyle(color: Colors.cyanAccent, fontFamily: 'monospace'),
          ),
          const SizedBox(width: 20),
          const Text(
            "ENERGY: 36K",
            style: TextStyle(
              color: Colors.yellowAccent,
              fontFamily: 'monospace',
            ),
          ),
          const Spacer(),
          // Functional Tabs
          _navTab(0, Icons.map, "SECTOR"),
          _navTab(1, Icons.villa, "STATION"),
          _navTab(2, Icons.science, "TECH"),
          _navTab(3, Icons.rocket_launch, "FLEET"),
          ElevatedButton.icon(
            icon: const Icon(Icons.logout),
            label: const Text("LOGOUT"),
            onPressed: () {
              // This single line triggers the entire UI transition back to Login
              ref.read(authProvider.notifier).logout();
            },
          ),
          const SizedBox(width: 20),
        ],
      ),
    );
  }

  Widget _navTab(int index, IconData icon, String label) {
    bool active = currentIndex == index;
    return GestureDetector(
      onTap: () => onTabChanged(index),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 10),
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
        decoration: BoxDecoration(
          color: active ? Colors.cyan.withOpacity(0.2) : Colors.transparent,
          border: Border.all(
            color: active ? Colors.cyanAccent : Colors.white24,
          ),
          borderRadius: BorderRadius.circular(4),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: active ? Colors.cyanAccent : Colors.white54,
              size: 20,
            ),
            Text(
              label,
              style: TextStyle(
                color: active ? Colors.cyanAccent : Colors.white54,
                fontSize: 9,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
