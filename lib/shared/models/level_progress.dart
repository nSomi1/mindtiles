import 'package:hive/hive.dart';

part 'level_progress.g.dart';

@HiveType(typeId: 0)
class LevelProgress extends HiveObject {
  @HiveField(0)
  final int levelId;

  @HiveField(1)
  final bool completed;

  @HiveField(2)
  final int stars;

  @HiveField(3)
  final int bestMoves;

  @HiveField(4)
  final int bestTime; // seconds

  LevelProgress({
    required this.levelId,
    required this.completed,
    required this.stars,
    required this.bestMoves,
    required this.bestTime,
  });
}
