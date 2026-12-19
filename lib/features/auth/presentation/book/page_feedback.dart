import 'package:flutter/services.dart';

/// Called once for every leaf that turns (and for small taps).
/// Add a page-turn sound here later, e.g. with the audioplayers package.
abstract final class PageFeedback {
  static void tick() {
    HapticFeedback.selectionClick();
    // TODO: play assets/sounds/page_flip.mp3
  }
}
