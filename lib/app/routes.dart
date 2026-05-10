import 'package:go_router/go_router.dart';

import '../features/puzzle_engine/puzzle_screen.dart';
import '../features/levels/levels_screen.dart';
import '../features/daily_challenge/daily_challenge_screen.dart';
import '../features/settings/settings_screen.dart';
import 'home_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      name: 'home',
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/levels',
      name: 'levels',
      builder: (context, state) => const LevelsScreen(),
    ),
    GoRoute(
      path: '/puzzle/:levelId',
      name: 'puzzle',
      builder: (context, state) {
        final levelId = int.parse(state.pathParameters['levelId'] ?? '1');
        return PuzzleScreen(levelId: levelId);
      },
    ),
    GoRoute(
      path: '/daily',
      name: 'daily',
      builder: (context, state) => const DailyChallengeScreen(),
    ),
    GoRoute(
      path: '/settings',
      name: 'settings',
      builder: (context, state) => const SettingsScreen(),
    ),
  ],
);
