import 'package:audioplayers/audioplayers.dart';
import 'package:hive/hive.dart';

class AudioService {
  static final AudioCache _cache = AudioCache(prefix: 'audio/');

  static bool get _soundEnabled =>
      Hive.box('settings').get('sound', defaultValue: true);

  static Future<void> playMove() async {
    if (!_soundEnabled) return;
    final player = AudioPlayer();
    await player.play(AssetSource('audio/tile_move.wav'));
  }

  static Future<void> playSolved() async {
    if (!_soundEnabled) return;
    final player = AudioPlayer();
    await player.play(AssetSource('audio/solved.wav'));
  }
}