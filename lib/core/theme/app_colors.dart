import 'package:flutter/material.dart';

/// Colour tokens: black ink and outlines on white paper, with pastel fills.
/// Widgets read text and control colours through `Theme.of(context)`; the
/// pastels are used directly as fills for cards and highlights.
abstract final class AppColors {
  static const Color ink = Color(0xFF000000);
  static const Color paper = Color(0xFFFFFFFF);

  /// Secondary text on paper and on every pastel (≥ 7:1 on paper).
  static const Color inkSoft = Color(0xFF3A3A3A);

  /// Muted text such as captions (≥ 4.5:1 on paper).
  static const Color inkMuted = Color(0xFF666666);

  /// Dots of the background grid.
  static const Color gridDot = Color(0xFFE2E2E2);

  static const Color sky = Color(0xFF9DDCFF);
  static const Color butter = Color(0xFFFFE68C);
  static const Color pink = Color(0xFFFFC9F0);
  static const Color lime = Color(0xFFAFFF9B);
  static const Color lilac = Color(0xFFE9CCFF);
  static const Color cream = Color(0xFFFFF2CC);

  /// Card fills, cycled through lists.
  static const List<Color> pastels = [sky, butter, pink, lime, lilac];
}
