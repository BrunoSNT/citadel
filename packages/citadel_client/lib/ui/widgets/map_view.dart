import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../widgets/village_node.dart';
import '../../providers/user_villages_provider.dart';

class MapView extends ConsumerStatefulWidget {
  const MapView({super.key});

  @override
  ConsumerState<MapView> createState() => _MapViewState();
}

class _MapViewState extends ConsumerState<MapView> {
  late TransformationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TransformationController();
    WidgetsBinding.instance.addPostFrameCallback((_) => _centerOnHome());
  }

  void _centerOnHome() {
    setState(() {
      // Centers the camera on the middle of the 5000x5000 map
      _controller.value = Matrix4.translationValues(-2250.0, -2300.0, 0.0);
    });
  }

  @override
  Widget build(BuildContext context) {
    // Watches the list of village IDs for the logged-in user
    final villageIdsAsync = ref.watch(userVillagesProvider);

    return villageIdsAsync.when(
      loading: () => const Center(
        child: CircularProgressIndicator(color: Colors.cyanAccent),
      ),
      error: (err, stack) => Center(
        child: Text(
          "SECTOR SCAN ERROR: $err",
          style: const TextStyle(color: Colors.red),
        ),
      ),
      data: (ids) {
        print("DEBUG: IDs found in sector: $ids"); //
        if (ids.isEmpty) return _buildEmptySector();

        return LayoutBuilder(
          builder: (context, constraints) {
            return Stack(
              children: [
                InteractiveViewer(
                  transformationController: _controller,
                  boundaryMargin: const EdgeInsets.all(5000),
                  minScale: 0.1,
                  maxScale: 2.0,
                  constrained: false,
                  child: Container(
                    width: 5000,
                    height: 5000,
                    color: const Color(0xFF0A0A0A),
                    child: Stack(
                      children: [
                        Positioned.fill(
                          child: CustomPaint(painter: TacticalLinesPainter()),
                        ),
                        // Render all villages found in this sector
                        ...ids.map((id) => VillageNode(villageId: id)),
                      ],
                    ),
                  ),
                ),
                _buildUIOverlay(),
              ],
            );
          },
        );
      },
    );
  }

  Widget _buildEmptySector() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.satellite_alt, size: 60, color: Colors.white24),
          const SizedBox(height: 20),
          const Text(
            "UNCLAIMED SECTOR DETECTED",
            style: TextStyle(color: Colors.white, letterSpacing: 2),
          ),
          const SizedBox(height: 30),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.cyanAccent),
            onPressed: () =>
                ref.read(userVillagesProvider.notifier).createFirstVillage(),
            child: const Text(
              "ESTABLISH CITADEL",
              style: TextStyle(color: Colors.black),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUIOverlay() {
    return Positioned(
      bottom: 20,
      right: 20,
      child: FloatingActionButton(
        backgroundColor: Colors.black,
        onPressed: _centerOnHome,
        child: const Icon(Icons.center_focus_strong, color: Colors.cyanAccent),
      ),
    );
  }
}

class TacticalLinesPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.cyanAccent.withOpacity(0.15)
      ..strokeWidth = 1.0;

    const double step = 250;
    for (double i = 0; i <= size.width; i += step) {
      canvas.drawLine(Offset(i, 0), Offset(i, size.height), paint);
      canvas.drawLine(Offset(0, i), Offset(size.width, i), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
