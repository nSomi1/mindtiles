class LevelDefinition {
  final int id;
  final int gridSize;
  final String name;
  final int difficulty; // 1 = easy, 2 = medium, 3 = hard

  const LevelDefinition({
    required this.id,
    required this.gridSize,
    required this.name,
    required this.difficulty,
  });
}
