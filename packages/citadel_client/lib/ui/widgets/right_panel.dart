// import 'package:citadel_client/state/game_state.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';

// class RightPanel extends StatelessWidget {
//   const RightPanel({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final gameState = context.watch<GameState>();
//     final node = gameState.selectedNode;

//     return Container(
//       width: 230,
//       decoration: BoxDecoration(
//         color: const Color(0xFF121212),
//         border: const Border(left: BorderSide(color: Colors.cyan, width: 1)),
//         boxShadow: [
//           BoxShadow(color: Colors.cyan.withOpacity(0.1), blurRadius: 10),
//         ],
//       ),
//       child: node == null
//           ? const Center(
//               child: Text(
//                 "SELECT A SECTOR",
//                 style: TextStyle(color: Colors.white24),
//               ),
//             )
//           : Column(
//               children: [
//                 _buildHeader(node.name, node.isUnderInterdict),
//                 const SizedBox(height: 20),
//                 const Icon(Icons.radar, size: 80, color: Colors.cyan),
//                 const Spacer(),
//                 _buildDataField("OWNER", node.owner),
//                 _buildDataField(
//                   "ENERGY",
//                   "+${node.productionRates['energy']}/s",
//                 ),
//                 const SizedBox(height: 20),
//                 ElevatedButton(
//                   onPressed: () {},
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.cyan[900],
//                   ),
//                   child: const Text("ESTABLISH LINK"),
//                 ),
//                 const SizedBox(height: 10),
//               ],
//             ),
//     );
//   }

//   Widget _buildHeader(String name, bool warning) {
//     return Container(
//       padding: const EdgeInsets.all(12),
//       color: warning
//           ? Colors.red.withOpacity(0.3)
//           : Colors.cyan.withOpacity(0.3),
//       width: double.infinity,
//       child: Text(
//         name,
//         textAlign: TextAlign.center,
//         style: const TextStyle(fontWeight: FontWeight.bold),
//       ),
//     );
//   }

//   Widget _buildDataField(String label, String value) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text(
//             label,
//             style: const TextStyle(color: Colors.white54, fontSize: 10),
//           ),
//           Text(
//             value,
//             style: const TextStyle(
//               color: Colors.cyanAccent,
//               fontSize: 11,
//               fontFamily: 'monospace',
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
