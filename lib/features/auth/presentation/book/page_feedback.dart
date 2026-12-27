import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/services.dart';

abstract final class PageFeedback {
  static final AudioPlayer _player = AudioPlayer()
    ..setPlayerMode(PlayerMode.lowLatency);

  static final AssetSource _flip = AssetSource('sounds/page_flip.mp3');

  static void tick() {
    HapticFeedback.selectionClick();
    _playSound();
  }

  static Future<void> _playSound() async {
    try {
      await _player.stop();
      await _player.play(_flip);
    } catch (_) {
    }
  }
}