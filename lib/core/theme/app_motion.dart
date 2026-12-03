import 'package:flutter/animation.dart';

/// One easing curve and a few durations, shared by every animation.
abstract final class AppMotion {
  static const Curve ease = Cubic(0.22, 1, 0.36, 1);

  /// Hover, press and toggle feedback.
  static const Duration fast = Duration(milliseconds: 160);

  /// Elements entering the screen.
  static const Duration enter = Duration(milliseconds: 480);

  /// Programmatic scroll between sections.
  static const Duration scroll = Duration(milliseconds: 700);

  /// Delay between staggered siblings.
  static const Duration stagger = Duration(milliseconds: 60);
}
