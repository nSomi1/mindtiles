import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mindtiles/features/puzzle_engine/controllers/puzzle_controller.dart';
import 'package:mindtiles/features/puzzle_engine/models/puzzle_state.dart';

void main() {
  group('PuzzleController', () {
    late ProviderContainer container;

    setUp(() {
      container = ProviderContainer();
    });

    tearDown(() {
      container.dispose();
    });

    test('initializes with correct grid size', () {
      final state = container.read(puzzleControllerProvider(1));
      expect(state.gridSize, equals(3)); // Level 1 = 3x3
      expect(state.tiles.length, equals(9));
    });

    test('starts with initial status', () {
      final state = container.read(puzzleControllerProvider(1));
      expect(state.status, equals(PuzzleStatus.initial));
    });

    test('has exactly one empty tile', () {
      final state = container.read(puzzleControllerProvider(1));
      final emptyTiles = state.tiles.where((t) => t.isEmpty);
      expect(emptyTiles.length, equals(1));
    });

    test('reset restores initial state', () {
      final controller = container.read(puzzleControllerProvider(1).notifier);
      controller.reset();
      final state = container.read(puzzleControllerProvider(1));
      expect(state.moves, equals(0));
      expect(state.status, equals(PuzzleStatus.initial));
    });
  });
}
