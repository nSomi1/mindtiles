import '../models/level_definition.dart';

class LevelDefinitions {
  static final List<LevelDefinition> _levels = [
    // Easy — 3x3 grids (levels 1–30)
    ...List.generate(30, (i) => LevelDefinition(
      id: i + 1,
      gridSize: 3,
      name: 'Tile ${i + 1}',
      difficulty: 1,
    )),
    // Medium — 4x4 grids (levels 31–70)
    ...List.generate(40, (i) => LevelDefinition(
      id: i + 31,
      gridSize: 4,
      name: 'Tile ${i + 31}',
      difficulty: 2,
    )),
    // Hard — 5x5 grids (levels 71–100)
    ...List.generate(30, (i) => LevelDefinition(
      id: i + 71,
      gridSize: 5,
      name: 'Tile ${i + 71}',
      difficulty: 3,
    )),
  ];

  static LevelDefinition getLevel(int id) {
    return _levels.firstWhere(
      (l) => l.id == id,
      orElse: () => _levels.first,
    );
  }

  static List<LevelDefinition> get all => List.unmodifiable(_levels);
}
