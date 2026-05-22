import 'package:flutter/material.dart';
import 'dart:math' as math;

class ActionRadial extends StatelessWidget {
  final VoidCallback onClose;
  const ActionRadial({super.key, required this.onClose});

  @override
  Widget build(BuildContext context) {
    // Positioning the menu items in a circle
    return Stack(
      alignment: Alignment.center,
      children: [
        // Background Glow/Ring
        CustomPaint(size: const Size(200, 200), painter: RadialMenuPainter()),
        // Menu Buttons
        _buildRadialButton(0, Icons.rocket_launch, "SEND FLEET"),
        _buildRadialButton(1, Icons.shield, "DEFENSE"),
        _buildRadialButton(2, Icons.radar, "SCAN"),
        _buildRadialButton(3, Icons.settings_input_component, "UPGRADE"),
      ],
    );
  }

  Widget _buildRadialButton(int index, IconData icon, String tooltip) {
    // Distribute buttons 90 degrees apart
    double angle = (index * 90) * (math.pi / 180);
    double radius = 70.0;

    return Transform.translate(
      offset: Offset(radius * math.cos(angle), radius * math.sin(angle)),
      child: IconButton(
        icon: Icon(icon, color: Colors.cyanAccent, size: 28),
        onPressed: () {
          print("Executing: $tooltip");
          onClose(); // Close after action
        },
      ),
    );
  }
}

class RadialMenuPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.cyanAccent.withOpacity(0.2)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;

    canvas.drawCircle(size.center(Offset.zero), size.width / 2.5, paint);

    // Draw decorative "targeting" notches
    final notchPaint = Paint()
      ..color = Colors.cyanAccent
      ..strokeWidth = 3;
    for (int i = 0; i < 4; i++) {
      double angle = (i * 90) * (math.pi / 180);
      canvas.drawLine(
        size.center(Offset(60 * math.cos(angle), 60 * math.sin(angle))),
        size.center(Offset(80 * math.cos(angle), 80 * math.sin(angle))),
        notchPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
