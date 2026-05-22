class ResearchLogic {
  /// Calculates the time required for the next research point.
  /// Formula: 5 seconds base + (2 seconds * total points already researched)
  static int secondsForNextPoint(int pointsResearchedTotal) {
    return 5 + (pointsResearchedTotal * 2);
  }

  /// Validates if a tech can be researched based on prerequisites.
  static bool isUnlocked(
      List<String> prerequisites, Set<String> completedTechIds) {
    if (prerequisites.isEmpty) return true;
    return prerequisites.every((id) => completedTechIds.contains(id));
  }

  /// Checks if the player can afford to start a research step.
  static bool canInvest(int availablePoints, String? activeId) {
    return availablePoints > 0 && activeId == null;
  }
}
