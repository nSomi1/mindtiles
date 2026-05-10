import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/levels/controllers/levels_controller.dart';
import '../shared/widgets/mt_button.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final totalCompleted = ref.watch(totalCompletedLevelsProvider);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('MindTiles', style: theme.textTheme.displayMedium),
                      Text(
                        'Train your brain, one tile at a time.',
                        style: theme.textTheme.bodyMedium,
                      ),
                    ],
                  ),
                  IconButton(
                    onPressed: () => context.push('/settings'),
                    icon: const Icon(Icons.settings_outlined),
                  ),
                ],
              ),

              const SizedBox(height: 40),

              // Progress Card
              _ProgressCard(totalCompleted: totalCompleted),

              const SizedBox(height: 32),

              // Main Actions
              MTButton(
                label: 'Play Levels',
                icon: Icons.grid_view_rounded,
                onPressed: () => context.push('/levels'),
                isPrimary: true,
              ),
              const SizedBox(height: 12),
              MTButton(
                label: 'Daily Challenge',
                icon: Icons.calendar_today_rounded,
                onPressed: () => context.push('/daily'),
              ),

              const Spacer(),

              // Footer
              Center(
                child: Text(
                  '🧩 Think. Slide. Solve.',
                  style: theme.textTheme.bodyMedium,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProgressCard extends StatelessWidget {
  final int totalCompleted;
  const _ProgressCard({required this.totalCompleted});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    const totalLevels = 100;
    final progress = totalCompleted / totalLevels;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Your Progress', style: theme.textTheme.headlineMedium),
                Text(
                  '$totalCompleted / $totalLevels',
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: theme.colorScheme.primary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 10,
                backgroundColor: theme.colorScheme.surfaceContainerHighest,
                valueColor: AlwaysStoppedAnimation(theme.colorScheme.primary),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
