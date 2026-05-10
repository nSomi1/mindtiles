import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../controllers/puzzle_controller.dart';
import '../models/tile.dart';
import '../../../app/theme.dart';

class PuzzleGrid extends ConsumerWidget {
  final int levelId;
  const PuzzleGrid({super.key, required this.levelId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(puzzleControllerProvider(levelId));
    final controller = ref.read(puzzleControllerProvider(levelId).notifier);
    final size = state.gridSize;

    return AspectRatio(
      aspectRatio: 1,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final tileSize = constraints.maxWidth / size;

          return Stack(
            children: state.tiles.map((tile) {
              if (tile.isEmpty) return const SizedBox.shrink();

              return AnimatedPositioned(
                duration: const Duration(milliseconds: 150),
                curve: Curves.easeInOut,
                left: tile.col * tileSize,
                top: tile.row * tileSize,
                width: tileSize,
                height: tileSize,
                child: GestureDetector(
                  onTap: () => controller.moveTile(tile),
                  child: _TileWidget(
                    tile: tile,
                    size: tileSize,
                    canMove: state.canMove(tile),
                  ),
                ),
              );
            }).toList(),
          );
        },
      ),
    );
  }
}

class _TileWidget extends StatelessWidget {
  final Tile tile;
  final double size;
  final bool canMove;

  const _TileWidget({
    required this.tile,
    required this.size,
    required this.canMove,
  });

  @override
  Widget build(BuildContext context) {
    final colorIndex = (tile.value - 1) % AppTheme.tileColors.length;
    final color = AppTheme.tileColors[colorIndex];

    return Padding(
      padding: const EdgeInsets.all(4),
      child: AnimatedScale(
        scale: canMove ? 1.03 : 1.0,
        duration: const Duration(milliseconds: 150),
        child: Container(
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: color.withValues(alpha: 0.4),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Center(
            child: Text(
              '${tile.value}',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
