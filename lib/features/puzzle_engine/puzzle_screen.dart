import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'controllers/puzzle_controller.dart';
import 'models/puzzle_state.dart';
import 'widgets/puzzle_grid.dart';
import 'widgets/puzzle_stats_bar.dart';
import 'widgets/solved_overlay.dart';
import '../levels/controllers/levels_controller.dart';

class PuzzleScreen extends ConsumerWidget {
  final int levelId;
  const PuzzleScreen({super.key, required this.levelId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state      = ref.watch(puzzleControllerProvider(levelId));
    final controller = ref.read(puzzleControllerProvider(levelId).notifier);

    // Save progress when solved
    if (state.status == PuzzleStatus.solved) {
      Future.microtask(() {
        ref.read(levelsControllerProvider.notifier)
            .completeLevel(levelId, state.moves, state.elapsed);
      });
    }

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios_new_rounded), onPressed: () => context.pop()),
        title: Text('Level $levelId'),
        actions: [IconButton(icon: const Icon(Icons.refresh_rounded), onPressed: controller.reset)],
      ),
      body: Stack(children: [
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            child: Column(children: [
              PuzzleStatsBar(state: state),
              const SizedBox(height: 24),
              Expanded(child: Center(child: PuzzleGrid(levelId: levelId))),
            ]),
          ),
        ),
        if (state.status == PuzzleStatus.solved)
          SolvedOverlay(
            moves: state.moves,
            elapsed: state.elapsed,
            levelId: levelId,
            onNext: () => context.pushReplacement('/puzzle/${levelId + 1}'),
            onMenu: () => context.go('/levels'),
          ),
      ]),
    );
  }
}