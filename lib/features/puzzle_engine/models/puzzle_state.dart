import 'package:equatable/equatable.dart';
import 'tile.dart';

enum PuzzleStatus { initial, playing, solved }

class PuzzleState extends Equatable {
  final List<Tile> tiles;
  final int gridSize;
  final int moves;
  final int levelId;
  final PuzzleStatus status;
  final Duration elapsed;

  const PuzzleState({
    required this.tiles,
    required this.gridSize,
    required this.levelId,
    this.moves = 0,
    this.status = PuzzleStatus.initial,
    this.elapsed = Duration.zero,
  });

  /// Returns the empty tile
  Tile get emptyTile => tiles.firstWhere((t) => t.isEmpty);

  /// Checks if a tile is adjacent to the empty tile (can be moved)
  bool canMove(Tile tile) {
    final empty = emptyTile;
    final rowDiff = (tile.row - empty.row).abs();
    final colDiff = (tile.col - empty.col).abs();
    return (rowDiff == 1 && colDiff == 0) || (rowDiff == 0 && colDiff == 1);
  }

  /// Returns true if the puzzle is in solved order
  bool get isSolved {
  final sorted = List<Tile>.from(tiles)
    ..sort((a, b) {
      final aIdx = a.row * gridSize + a.col;
      final bIdx = b.row * gridSize + b.col;
      return aIdx.compareTo(bIdx);
    });

  for (int i = 0; i < sorted.length - 1; i++) {
    if (sorted[i].id != i + 1) return false;
  }

  // empty tile must be at bottom right
  final empty = emptyTile;
  return empty.row == gridSize - 1 && empty.col == gridSize - 1;
}
  PuzzleState copyWith({
    List<Tile>? tiles,
    int? moves,
    PuzzleStatus? status,
    Duration? elapsed,
  }) {
    return PuzzleState(
      tiles: tiles ?? this.tiles,
      gridSize: gridSize,
      levelId: levelId,
      moves: moves ?? this.moves,
      status: status ?? this.status,
      elapsed: elapsed ?? this.elapsed,
    );
  }

  @override
  List<Object?> get props => [tiles, gridSize, moves, levelId, status, elapsed];
}
