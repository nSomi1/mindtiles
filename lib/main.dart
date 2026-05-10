import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'app/routes.dart';
import 'app/theme.dart';
import 'shared/models/level_progress.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Lock to portrait mode
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);

  // Initialize Hive local storage
  await Hive.initFlutter();
  Hive.registerAdapter(LevelProgressAdapter());
  await Hive.openBox<LevelProgress>('level_progress');
  await Hive.openBox('settings');

  runApp(
    const ProviderScope(
      child: MindTilesApp(),
    ),
  );
}

class MindTilesApp extends ConsumerWidget {
  const MindTilesApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      title: 'MindTiles',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      routerConfig: appRouter,
    );
  }
}
