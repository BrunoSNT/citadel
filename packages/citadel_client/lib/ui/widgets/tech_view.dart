// import 'package:flutter/material.dart';
// import '../../state/game_state.dart';

// class TechView extends StatelessWidget {
//   const TechView({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final state = context.watch<GameState>();

//     return Container(
//       color: const Color(0xFF0D1117),
//       padding: const EdgeInsets.all(20),
//       child: Column(
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const Text(
//                     "RESEARCH LAB",
//                     style: TextStyle(
//                       color: Colors.cyanAccent,
//                       fontSize: 18,
//                       letterSpacing: 2,
//                     ),
//                   ),
//                   Text(
//                     "AVAILABLE POINTS: ${state.availablePoints}",
//                     style: const TextStyle(color: Colors.white70, fontSize: 12),
//                   ),
//                 ],
//               ),
//               IconButton(
//                 icon: Icon(
//                   state.isTreeView ? Icons.list : Icons.account_tree,
//                   color: Colors.cyanAccent,
//                 ),
//                 onPressed: () => state.toggleTechView(),
//               ),
//             ],
//           ),
//           const Divider(color: Colors.cyan, thickness: 0.5),
//           Expanded(
//             child: state.isTreeView
//                 ? _buildTreeView(context, state)
//                 : _buildListView(context, state),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildTreeView(BuildContext context, GameState state) {
//     return SingleChildScrollView(
//       child: Column(
//         children: [
//           const SizedBox(height: 20),
//           _techNode(context, state, state.techTree[0]),
//           const Icon(Icons.arrow_downward, color: Colors.cyanAccent, size: 30),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               _techNode(context, state, state.techTree[1]),
//               const SizedBox(width: 40),
//               _techNode(context, state, state.techTree[2]),
//             ],
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildListView(BuildContext context, GameState state) {
//     return ListView.builder(
//       itemCount: state.techTree.length,
//       itemBuilder: (context, index) {
//         final tech = state.techTree[index];
//         return _buildListTile(context, state, tech);
//       },
//     );
//   }

//   Widget _buildListTile(
//     BuildContext context,
//     GameState state,
//     TechProject tech,
//   ) {
//     bool isDone = state.completedTechIds.contains(tech.id);
//     bool isActive = state.activeResearchId == tech.id;
//     int currentPts = state.investedPoints[tech.id] ?? 0;

//     return Card(
//       color: Colors.white.withOpacity(0.03),
//       child: ListTile(
//         leading: Icon(tech.icon, color: isDone ? Colors.green : Colors.cyan),
//         title: Text(tech.name, style: const TextStyle(color: Colors.white)),
//         subtitle: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text("$currentPts / ${tech.totalPoints} PTS"),
//             if (isActive)
//               LinearProgressIndicator(value: state.currentTimerProgress),
//           ],
//         ),
//         trailing: isDone
//             ? const Icon(Icons.check, color: Colors.green)
//             : ElevatedButton(
//                 onPressed: () => state.investPoint(tech.id),
//                 child: Text(isActive ? "WAIT" : "INVEST"),
//               ),
//       ),
//     );
//   }

//   Widget _techNode(BuildContext context, GameState state, TechProject tech) {
//     bool isDone = state.completedTechIds.contains(tech.id);
//     bool isActive = state.activeResearchId == tech.id;
//     bool isLocked = !state.isAvailable(tech) && !isDone;
//     // Map usage: lookup the int points for this tech ID
//     int currentPoints = state.investedPoints[tech.id] ?? 0;

//     return GestureDetector(
//       onTap: isLocked || isDone ? null : () => state.investPoint(tech.id),
//       child: Padding(
//         padding: const EdgeInsets.all(10.0),
//         child: Column(
//           children: [
//             Stack(
//               alignment: Alignment.center,
//               children: [
//                 Icon(
//                   Icons.hexagon,
//                   size: 75,
//                   color: isDone
//                       ? Colors.green.withOpacity(0.2)
//                       : (isActive
//                             ? Colors.cyanAccent.withOpacity(0.2)
//                             : Colors.white10),
//                 ),
//                 Icon(
//                   tech.icon,
//                   color: isDone
//                       ? Colors.green
//                       : (isLocked ? Colors.white24 : Colors.cyanAccent),
//                   size: 30,
//                 ),
//                 if (isActive)
//                   CircularProgressIndicator(
//                     // currentTimerProgress is the double (0.0 to 1.0)
//                     value: state.currentTimerProgress,
//                     color: Colors.yellowAccent,
//                     strokeWidth: 3,
//                   ),
//               ],
//             ),
//             const SizedBox(height: 5),
//             Text(
//               tech.name,
//               style: TextStyle(
//                 color: isLocked ? Colors.white24 : Colors.white,
//                 fontSize: 10,
//               ),
//             ),
//             Text(
//               isDone ? "DONE" : "$currentPoints / ${tech.totalPoints}",
//               style: TextStyle(
//                 color: isDone ? Colors.green : Colors.cyanAccent,
//                 fontSize: 9,
//                 fontFamily: 'monospace',
//               ),
//             ),
//             if (isActive)
//               Text(
//                 "${(state.secondsForNextPoint * (1 - state.currentTimerProgress)).toInt()}s",
//                 style: const TextStyle(color: Colors.yellowAccent, fontSize: 9),
//               ),
//           ],
//         ),
//       ),
//     );
//   }
// }
