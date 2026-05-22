class NodeModel {
  final String id;
  final String name;
  final double x;
  final double y;
  final String owner;
  final bool isHome;
  final Map<String, double> productionRates;
  final bool isUnderInterdict;

  NodeModel({
    required this.id,
    required this.name,
    required this.x,
    required this.y,
    required this.owner,
    this.isHome = false,
    this.productionRates = const {'energy': 1.2, 'credits': 5.0},
    this.isUnderInterdict = false,
  });
}
