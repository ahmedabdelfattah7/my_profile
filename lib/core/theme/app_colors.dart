import 'package:flutter/material.dart';

/// Raw colour tokens. Widgets read colours through `Theme.of(context)`;
/// only the theme and the always-dark terminal use these directly.
abstract final class AppColors {
  // Brand accent.
  static const Color gold = Color(0xFFFFC738);
  static const Color goldOnDark = Color(0xFFFFD166);

  /// Darker gold for accent text on light surfaces (≥4.5:1 contrast).
  static const Color goldInk = Color(0xFF8A5A00);

  // Light: warm neutral ramp.
  static const Color lightBackground = Color(0xFFF7F4EE);
  static const Color lightSurface = Color(0xFFFDFBF7);
  static const Color lightRaised = Color(0xFFEFE9DF);
  static const Color lightText = Color(0xFF1F1B16);
  static const Color lightTextSecondary = Color(0xFF5E554A);
  static const Color lightTextMuted = Color(0xFF7B7266);
  static const Color lightPositive = Color(0xFF16A34A);

  // Dark: warm neutral ramp.
  static const Color darkBackground = Color(0xFF161513);
  static const Color darkSurface = Color(0xFF1C1A18);
  static const Color darkRaised = Color(0xFF262421);
  static const Color darkText = Color(0xFFEFE9DE);
  static const Color darkTextSecondary = Color(0xFFAAA398);
  static const Color darkTextMuted = Color(0xFF8A847A);
  static const Color darkPositive = Color(0xFF4CC38A);

  // Terminal window: dark in both themes.
  static const Color terminalBackground = Color(0xFF12110F);
  static const Color terminalBar = Color(0xFF1F1D1A);
  static const Color terminalText = Color(0xFFB9E4C2);
  static const Color terminalCommand = Color(0xFFEFE9DE);
  static const Color terminalRed = Color(0xFFE5484D);
  static const Color terminalAmber = Color(0xFFF5B83D);
  static const Color terminalGreen = Color(0xFF4CC38A);
}
