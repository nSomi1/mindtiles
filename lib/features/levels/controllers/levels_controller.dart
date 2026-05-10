import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';

import '../../../shared/models/level_progress.dart';

final levelsControllerProvider =
    StateNotifierProvider<LevelsController, Map<int, LevelProgress>>(
  (ref) => LevelsController(),
);

final totalCompletedLevelsProvider = Provider<int>((ref) {
  final progress = ref.watch(levelsControllerProvider);
  return progress.values.where((p) => p.completed).length;
});

class LevelsController extends StateNotifier<Map<int, LevelProgress>> {
  late Box<LevelProgress> _box;

  LevelsController() : super({}) {
    _loadProgress();
  }

  void _loadProgress() {
    _box = Hive.box<LevelProgress>('level_progress');
    final map = {
      for (final entry in _box.toMap().entries)
        entry.key as int: entry.value,
    };
    state = map;
  }

  Future<void> completeLevel(int levelId, int moves, Duration time) async {
    final existing = state[levelId];
    final stars = _calculateStars(moves);

    // Only update if improved
    if (existing == null || stars > existing.stars) {
      final progress = LevelProgress(
        levelId: levelId,
        completed: true,
        stars: stars,
        bestMoves: moves,
        bestTime: time.inSeconds,
      );
      await _box.put(levelId, progress);
      state = {...state, levelId: progress};
    }
  }

  int _calculateStars(int moves) {
    if (moves <= 20) return 3;
    if (moves <= 40) return 2;
    return 1;
  }

  bool isUnlocked(int levelId) {
    if (levelId <= 1) return true;
    return state[levelId - 1]?.completed ?? false;
  }
}
