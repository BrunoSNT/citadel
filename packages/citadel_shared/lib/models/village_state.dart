class VillageState {
  final String id;
  final String name;
  final double x; // Add this
  final double y; // Add this
  final int wood;
  final int gold;

  VillageState({
    required this.id,
    required this.name,
    required this.x,
    required this.y,
    required this.wood,
    required this.gold,
  });

  factory VillageState.fromJson(Map<String, dynamic> json) {
    return VillageState(
      id: json['id'] as String,
      name: json['name'] as String,
      x: (json['x'] as num).toDouble(),
      y: (json['y'] as num).toDouble(),
      wood: json['wood'] as int? ?? 0,
      gold: json['gold'] as int? ?? 0,
    );
  }

  VillageState copyWith(
      {String? name, double? x, double? y, int? wood, int? gold}) {
    return VillageState(
      id: id,
      name: name ?? this.name,
      x: x ?? this.x,
      y: y ?? this.y,
      wood: wood ?? this.wood,
      gold: gold ?? this.gold,
    );
  }
}
