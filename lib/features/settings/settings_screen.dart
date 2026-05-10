import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

final soundEnabledProvider = StateProvider<bool>((ref) {
  return Hive.box('settings').get('sound', defaultValue: true);
});

final hapticsEnabledProvider = StateProvider<bool>((ref) {
  return Hive.box('settings').get('haptics', defaultValue: true);
});

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final soundEnabled = ref.watch(soundEnabledProvider);
    final hapticsEnabled = ref.watch(hapticsEnabledProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Preferences', style: theme.textTheme.headlineMedium),
          const SizedBox(height: 12),

          Card(
            child: Column(
              children: [
                SwitchListTile(
                  title: const Text('Sound Effects'),
                  subtitle: const Text('Toggle in-game sounds'),
                  value: soundEnabled,
                  onChanged: (val) {
                    ref.read(soundEnabledProvider.notifier).state = val;
                    Hive.box('settings').put('sound', val);
                  },
                ),
                const Divider(height: 1),
                SwitchListTile(
                  title: const Text('Haptic Feedback'),
                  subtitle: const Text('Vibrate on tile move'),
                  value: hapticsEnabled,
                  onChanged: (val) {
                    ref.read(hapticsEnabledProvider.notifier).state = val;
                    Hive.box('settings').put('haptics', val);
                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),
          Text('About', style: theme.textTheme.headlineMedium),
          const SizedBox(height: 12),

          const Card(
            child: ListTile(
              title: Text('MindTiles'),
              subtitle: Text('Version 1.0.0 • Built with Flutter'),
              leading: Icon(Icons.info_outline_rounded),
            ),
          ),
        ],
      ),
    );
  }
}
