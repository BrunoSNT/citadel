// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import '../../state/game_state.dart';

// class StationView extends StatelessWidget {
//   const StationView({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final state = context.watch<GameState>();
//     const int gridSize = 10; // 10x10 grid
//     const double tileSize = 60.0;

//     return Center(
//       child: InteractiveViewer(
//         boundaryMargin: const EdgeInsets.all(100),
//         minScale: 0.5,
//         maxScale: 2.0,
//         child: Container(
//           width: gridSize * tileSize,
//           height: gridSize * tileSize,
//           color: Colors.green[900]!.withOpacity(0.2), // Village floor
//           child: Stack(
//             children: [
//               // 1. Draw the Grid Lines
//               CustomPaint(
//                 size: const Size(gridSize * tileSize, gridSize * tileSize),
//                 painter: VillageGridPainter(gridSize, tileSize),
//               ),

//               // 2. Render Placed Buildings
//               ...state.stationBuildings.map(
//                 (b) => Positioned(
//                   left: b.x * tileSize,
//                   top: b.y * tileSize,
//                   child: _buildBuildingIcon(b.type, tileSize),
//                 ),
//               ),

//               // 3. Transparent Tap Overlay for building
//               GridView.builder(
//                 physics: const NeverScrollableScrollPhysics(),
//                 gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                   crossAxisCount: gridSize,
//                 ),
//                 itemCount: gridSize * gridSize,
//                 itemBuilder: (context, index) {
//                   int x = index % gridSize;
//                   int y = index ~/ gridSize;
//                   return GestureDetector(
//                     onTap: () => _handleTileClick(context, state, x, y),
//                     child: Container(
//                       decoration: BoxDecoration(
//                         border: Border.all(
//                           color: Colors.white.withOpacity(0.05),
//                         ),
//                       ),
//                     ),
//                   );
//                 },
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   void _handleTileClick(BuildContext context, GameState state, int x, int y) {
//     // Show a small menu to pick a building
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: Text("Construct at $x, $y"),
//         actions: [
//           TextButton(
//             onPressed: () {
//               state.placeBuilding("Housing", x, y);
//               Navigator.pop(context);
//             },
//             child: const Text("HOUSING"),
//           ),
//           TextButton(
//             onPressed: () {
//               state.placeBuilding("Barracks", x, y);
//               Navigator.pop(context);
//             },
//             child: const Text("BARRACKS"),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildBuildingIcon(String type, double size) {
//     return Container(
//       width: size,
//       height: size,
//       decoration: BoxDecoration(
//         color: Colors.cyanAccent.withOpacity(0.3),
//         border: Border.all(color: Colors.cyanAccent),
//       ),
//       child: Icon(_getIconForType(type), color: Colors.white, size: 30),
//     );
//   }

//   IconData _getIconForType(String type) {
//     if (type == "Housing") return Icons.home;
//     if (type == "Barracks") return Icons.security;
//     return Icons.settings;
//   }
// }

// class VillageGridPainter extends CustomPainter {
//   final int size;
//   final double tile;
//   VillageGridPainter(this.size, this.tile);

//   @override
//   void paint(Canvas canvas, Size size) {
//     final paint = Paint()
//       ..color = Colors.white12
//       ..strokeWidth = 1;
//     for (double i = 0; i <= size.width; i += tile) {
//       canvas.drawLine(Offset(i, 0), Offset(i, size.height), paint);
//       canvas.drawLine(Offset(0, i), Offset(size.width, i), paint);
//     }
//   }

//   @override
//   bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
// }
