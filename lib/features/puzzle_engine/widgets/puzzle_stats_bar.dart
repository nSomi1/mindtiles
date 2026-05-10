import 'package:flutter/material.dart';
import '../models/puzzle_state.dart';

class PuzzleStatsBar extends StatelessWidget {
  final PuzzleState state;
  const PuzzleStatsBar({super.key, required this.state});

  String _formatDuration(Duration d) {
    final m = d.inMinutes.toString().padLeft(2, '0');
    final s = (d.inSeconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _StatChip(
          icon: Icons.swap_horiz_rounded,
          label: 'Moves',
          value: '${state.moves}',
          theme: theme,
        ),
        _StatChip(
          icon: Icons.timer_outlined,
          label: 'Time',
          value: _formatDuration(state.elapsed),
          theme: theme,
        ),
        _StatChip(
          icon: Icons.grid_4x4_rounded,
          label: 'Grid',
          value: '${state.gridSize}×${state.gridSize}',
          theme: theme,
        ),
      ],
    );
  }
}

class _StatChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final ThemeData theme;

  const _StatChip({
    required this.icon,
    required this.label,
    required this.value,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Icon(icon, size: 18, color: theme.colorScheme.primary),
          const SizedBox(height: 4),
          Text(value, style: theme.textTheme.headlineMedium?.copyWith(fontSize: 18)),
          Text(label, style: theme.textTheme.bodyMedium),
        ],
      ),
    );
  }
}
