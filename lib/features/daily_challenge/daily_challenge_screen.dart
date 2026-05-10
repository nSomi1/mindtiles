import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

class DailyChallengeScreen extends ConsumerWidget {
  const DailyChallengeScreen({super.key});

  /// Generates a deterministic level ID from today's date
  int get _todayLevelId {
    final now = DateTime.now();
    return (now.year * 1000 + now.month * 100 + now.day) % 100 + 1;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final dateLabel = DateFormat('EEEE, MMMM d').format(DateTime.now());

    return Scaffold(
      appBar: AppBar(title: const Text('Daily Challenge')),
      body: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Today's Puzzle", style: theme.textTheme.displayMedium),
            const SizedBox(height: 8),
            Text(dateLabel, style: theme.textTheme.bodyMedium),

            const SizedBox(height: 40),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    const Icon(Icons.calendar_today_rounded, size: 48),
                    const SizedBox(height: 12),
                    Text(
                      'New puzzle every day!',
                      style: theme.textTheme.headlineMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Compete with players worldwide. Your score resets at midnight.',
                      style: theme.textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),
                    FilledButton.icon(
                      onPressed: () => context.push('/puzzle/$_todayLevelId'),
                      icon: const Icon(Icons.play_arrow_rounded),
                      label: const Text('Start Challenge'),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
