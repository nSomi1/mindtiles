import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mindtiles/features/levels/controllers/levels_controller.dart';
import 'package:mindtiles/features/levels/data/level_definitions.dart';

class LevelsScreen extends ConsumerWidget {
  const LevelsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final progress = ref.watch(levelsControllerProvider);
    final controller = ref.read(levelsControllerProvider.notifier);
    final levels = LevelDefinitions.all;

    return Scaffold(
      appBar: AppBar(title: const Text('Levels')),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
        ),
        itemCount: levels.length,
        itemBuilder: (context, index) {
          final level = levels[index];
          final p = progress[level.id];
          final unlocked = controller.isUnlocked(level.id);

          return GestureDetector(
            onTap: unlocked
                ? () => context.push('/puzzle/${level.id}')
                : null,
            child: _LevelCard(
              levelId: level.id,
              stars: p?.stars ?? 0,
              unlocked: unlocked,
              difficulty: level.difficulty,
            ),
          );
        },
      ),
    );
  }
}

class _LevelCard extends StatelessWidget {
  final int levelId;
  final int stars;
  final bool unlocked;
  final int difficulty;

  const _LevelCard({
    required this.levelId,
    required this.stars,
    required this.unlocked,
    required this.difficulty,
  });

  Color get _difficultyColor {
    switch (difficulty) {
      case 1: return Colors.green;
      case 2: return Colors.orange;
      case 3: return Colors.red;
      default: return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AnimatedOpacity(
      opacity: unlocked ? 1.0 : 0.4,
      duration: const Duration(milliseconds: 200),
      child: Container(
        decoration: BoxDecoration(
          color: unlocked
              ? theme.colorScheme.surfaceContainerHighest
              : theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: _difficultyColor.withValues(alpha: 0.4), width: 1.5),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (!unlocked)
              const Icon(Icons.lock_outline_rounded, size: 20)
            else
              Text(
                '$levelId',
                style: theme.textTheme.headlineMedium,
              ),
            if (stars > 0) ...[
              const SizedBox(height: 4),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(3, (i) => Icon(
                  i < stars ? Icons.star_rounded : Icons.star_border_rounded,
                  size: 10,
                  color: Colors.amber,
                )),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
