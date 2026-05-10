import 'dart:async';
import 'dart:math';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../shared/services/audio_service.dart';
import '../models/tile.dart';
import '../models/puzzle_state.dart';
import '../../levels/data/level_definitions.dart';

final puzzleControllerProvider =
    StateNotifierProvider.family<PuzzleController, PuzzleState, int>(
  (ref, levelId) => PuzzleController(levelId: levelId),
);

class PuzzleController extends StateNotifier<PuzzleState> {
  Timer? _timer;

  PuzzleController({required int levelId})
      : super(_buildInitialState(levelId)) {
    _shuffle();
  }

  // ── Public API ──────────────────────────────────────────────────────────────

  /// Called when the user taps a tile
 void moveTile(Tile tile) {
  if (state.status == PuzzleStatus.solved || !state.canMove(tile)) return;
  if (state.status == PuzzleStatus.initial) startTimer();

  final e = state.emptyTile;
  final updated = state.tiles.map((t) {
    if (t.id == tile.id) return t.copyWith(row: e.row, col: e.col);
    if (t.id == e.id)    return t.copyWith(row: tile.row, col: tile.col);
    return t;
  }).toList();

  state = state.copyWith(tiles: updated, moves: state.moves + 1, status: PuzzleStatus.playing);

  AudioService.playMove(); // 👈 add this

  if (state.isSolved) {
    stopTimer();
    AudioService.playSolved(); // 👈 add this
    state = state.copyWith(status: PuzzleStatus.solved);
  }
}

  void startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      state = state.copyWith(elapsed: state.elapsed + const Duration(seconds: 1));
    });
  }

  void stopTimer() => _timer?.cancel();

  void reset() {
    stopTimer();
    state = _buildInitialState(state.levelId);
    _shuffle();
  }

  // ── Private ─────────────────────────────────────────────────────────────────

  void _onSolved() {
    stopTimer();
    state = state.copyWith(status: PuzzleStatus.solved);
  }

  void _shuffle() {
    final rng = Random();
    List<Tile> tiles = List.from(state.tiles);

    // Perform many random valid moves to guarantee solvability
    for (int i = 0; i < 200; i++) {
      final emptyIdx = tiles.indexWhere((t) => t.isEmpty);
      final empty = tiles[emptyIdx];

      // Find all valid neighbors
      final neighbors = tiles.where((t) {
        final rd = (t.row - empty.row).abs();
        final cd = (t.col - empty.col).abs();
        return (rd == 1 && cd == 0) || (rd == 0 && cd == 1);
      }).toList();

      if (neighbors.isEmpty) continue;

      final neighbor = neighbors[rng.nextInt(neighbors.length)];
      final nIdx = tiles.indexOf(neighbor);

      // Swap positions
      final tempRow = empty.row;
      final tempCol = empty.col;
      tiles[emptyIdx] = empty.copyWith(row: neighbor.row, col: neighbor.col);
      tiles[nIdx] = neighbor.copyWith(row: tempRow, col: tempCol);
    }

    state = state.copyWith(tiles: tiles, status: PuzzleStatus.initial);
  }

  static PuzzleState _buildInitialState(int levelId) {
    final def = LevelDefinitions.getLevel(levelId);
    final size = def.gridSize;
    final tiles = <Tile>[];

    for (int i = 0; i < size * size; i++) {
      final row = i ~/ size;
      final col = i % size;
      tiles.add(Tile(
        id: i, // id 0 = empty tile
        value: i,
        row: row,
        col: col,
      ));
    }

    return PuzzleState(tiles: tiles, gridSize: size, levelId: levelId);
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
