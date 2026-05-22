import '../models/tech_project.dart';

class TechData {
  static final List<TechProject> techTree = [
    TechProject(
      id: "shield_1",
      name: "Shield Caps",
      totalPoints: 8,
      iconName: "shield",
    ),
    TechProject(
      id: "engine_1",
      name: "Warp Drive",
      totalPoints: 12,
      iconName: "speed",
      prerequisites: ["shield_1"],
    ),
    TechProject(
      id: "weapon_1",
      name: "Laser Array",
      totalPoints: 6,
      iconName: "gps_fixed",
      prerequisites: ["shield_1"],
    ),
  ];
}
