import 'dart:async';
import 'package:flutter/material.dart';
import 'package:citadel_shared/models/node_model.dart';

class TechProject {
  final String id;
  final String name;
  final int totalPoints;
  final IconData icon;
  final List<String> prerequisites;

  TechProject({
    required this.id,
    required this.name,
    required this.totalPoints,
    required this.icon,
    this.prerequisites = const [],
  });
}

class BuildingInstance {
  final String type;
  final int x; // Grid X (0-9)
  final int y; // Grid Y (0-9)

  BuildingInstance({required this.type, required this.x, required this.y});
}

class GameState extends ChangeNotifier {
  // --- TECH DATA ---
  final List<TechProject> techTree = [
    TechProject(
      id: "shield_1",
      name: "Shield Caps",
      totalPoints: 8,
      icon: Icons.shield,
    ),
    TechProject(
      id: "engine_1",
      name: "Warp Drive",
      totalPoints: 12,
      icon: Icons.speed,
      prerequisites: ["shield_1"],
    ),
    TechProject(
      id: "weapon_1",
      name: "Laser Array",
      totalPoints: 6,
      icon: Icons.gps_fixed,
      prerequisites: ["shield_1"],
    ),
  ];

  // --- MAP DATA ---
  final List<NodeModel> sectorNodes = [
    NodeModel(
      id: '1',
      name: 'Alpha Station',
      x: 2500,
      y: 2500,
      owner: 'Jaxi',
      isHome: true,
    ),
    NodeModel(
      id: '2',
      name: 'Outpost 7',
      x: 2200,
      y: 2300,
      owner: 'kid SCETTRO',
    ),
  ];

  // Store buildings for the home station (Alpha Station)
  List<BuildingInstance> stationBuildings = [
    BuildingInstance(type: 'Command Center', x: 4, y: 4),
  ];

  void placeBuilding(String type, int x, int y) {
    stationBuildings.add(BuildingInstance(type: type, x: x, y: y));
    notifyListeners();
  }

  // --- UI & SELECTION STATE ---
  NodeModel? _selectedNode;
  NodeModel? get selectedNode => _selectedNode;
  bool isTreeView = true;
  List<String> fleetUnits = ["Scout Drone", "Heavy Frigate"];

  // --- RESEARCH ENGINE STATE ---
  int availablePoints = 20;
  int pointsResearchedTotal = 0; // Cumulative successful research steps
  Map<String, int> investedPoints = {}; // Current points in each tech
  Set<String> completedTechIds = {};

  String? activeResearchId; // ID of the tech currently receiving a point
  double currentTimerProgress = 0.0;
  Timer? _stepTimer;

  // --- LOGIC & GETTERS ---

  // Difficulty: Each new point takes longer based on total researched points
  int get secondsForNextPoint => 5 + (pointsResearchedTotal * 2);

  // Safely get the project currently being researched
  TechProject? get activeProject {
    if (activeResearchId == null) return null;
    try {
      return techTree.firstWhere((t) => t.id == activeResearchId);
    } catch (_) {
      return null;
    }
  }

  NodeModel get homeNode => sectorNodes.firstWhere((n) => n.isHome);

  // Check if a tech is unlocked and not yet finished
  bool isAvailable(TechProject tech) {
    if (completedTechIds.contains(tech.id)) return false;
    return tech.prerequisites.every(
      (reqId) => completedTechIds.contains(reqId),
    );
  }

  // --- ACTIONS ---

  void selectNode(NodeModel node) {
    _selectedNode = node;
    notifyListeners();
  }

  void deselect() {
    _selectedNode = null;
    notifyListeners();
  }

  void toggleTechView() {
    isTreeView = !isTreeView;
    notifyListeners();
  }

  /// Spend one available point to start a research timer for a specific tech
  void investPoint(String techId) {
    // Basic checks: must have points, no active timer, and tech not finished
    if (availablePoints <= 0 || activeResearchId != null) return;
    if (completedTechIds.contains(techId)) return;

    final tech = techTree.firstWhere((t) => t.id == techId);

    activeResearchId = techId;
    availablePoints--;
    currentTimerProgress = 0.0;

    int secondsPassed = 0;
    final int requiredTime = secondsForNextPoint;

    _stepTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      secondsPassed++;
      currentTimerProgress = secondsPassed / requiredTime;

      if (secondsPassed >= requiredTime) {
        // Step 1: Add the researched point to the specific tech
        investedPoints[techId] = (investedPoints[techId] ?? 0) + 1;

        // Step 2: Increase global difficulty for the next point
        pointsResearchedTotal++;

        // Step 3: Cleanup timer state
        activeResearchId = null;
        currentTimerProgress = 0.0;
        timer.cancel();

        // Step 4: Check if this point finished the entire tech project
        if (investedPoints[techId]! >= tech.totalPoints) {
          completedTechIds.add(techId);
        }
      }
      notifyListeners();
    });
    notifyListeners();
  }

  @override
  void dispose() {
    _stepTimer?.cancel();
    super.dispose();
  }
}
