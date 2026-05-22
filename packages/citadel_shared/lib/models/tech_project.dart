import 'package:json_annotation/json_annotation.dart';

part 'tech_project.g.dart';

@JsonSerializable()
class TechProject {
  final String id;
  final String name;
  final int totalPoints;

  // We use a String for the icon name to keep the shared package
  // free of Flutter-specific 'IconData' dependencies.
  final String iconName;
  final List<String> prerequisites;

  TechProject({
    required this.id,
    required this.name,
    required this.totalPoints,
    required this.iconName,
    this.prerequisites = const [],
  });

  factory TechProject.fromJson(Map<String, dynamic> json) =>
      _$TechProjectFromJson(json);
  Map<String, dynamic> toJson() => _$TechProjectToJson(this);
}
