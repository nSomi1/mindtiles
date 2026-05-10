import 'package:flutter/material.dart';
import '../../../shared/widgets/mt_button.dart';

class SolvedOverlay extends StatelessWidget {
  final int moves;
  final Duration elapsed;
  final int levelId;
  final VoidCallback onNext;
  final VoidCallback onMenu;

  const SolvedOverlay({
    super.key,
    required this.moves,
    required this.elapsed,
    required this.levelId,
    required this.onNext,
    required this.onMenu,
  });

  String _formatDuration(Duration d) {
    final m = d.inMinutes.toString().padLeft(2, '0');
    final s = (d.inSeconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  int get _stars {
    if (moves <= 20) return 3;
    if (moves <= 40) return 2;
    return 1;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final stars = _stars;

    return Container(
      color: Colors.black54,
      child: Center(
        child: Card(
          margin: const EdgeInsets.symmetric(horizontal: 32),
          child: Padding(
            padding: const EdgeInsets.all(28),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Solved! 🎉', style: theme.textTheme.displayMedium),
                const SizedBox(height: 16),

                // Stars
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(3, (i) => Icon(
                    i < stars ? Icons.star_rounded : Icons.star_outline_rounded,
                    color: i < stars ? Colors.amber : Colors.grey,
                    size: 36,
                  )),
                ),

                const SizedBox(height: 16),
                Text('$moves moves · ${_formatDuration(elapsed)}',
                    style: theme.textTheme.bodyMedium),

                const SizedBox(height: 24),
                MTButton(
                  label: 'Next Level',
                  icon: Icons.arrow_forward_rounded,
                  onPressed: onNext,
                  isPrimary: true,
                ),
                const SizedBox(height: 10),
                MTButton(
                  label: 'Level Menu',
                  icon: Icons.grid_view_rounded,
                  onPressed: onMenu,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
