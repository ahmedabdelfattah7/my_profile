import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

abstract final class AppTextStyles {
  /// The one family. google_fonts registers one font file per weight, so
  /// pass the weight here: `copyWith(fontWeight:)` on an existing style would
  /// keep the regular file and fake the weight.
  static TextStyle sans({FontWeight weight = FontWeight.w400}) =>
      GoogleFonts.outfit(fontWeight: weight);

  /// Every variant the app uses, for preloading.
  static List<TextStyle> get allVariants => [
    sans(),
    sans(weight: FontWeight.w500),
    sans(weight: FontWeight.w600),
  ];

  static TextTheme textTheme({
    required Color primary,
    required Color secondary,
    required Color muted,
  }) {
    final regular = sans().copyWith(color: primary);
    final medium = sans(weight: FontWeight.w500).copyWith(color: primary);
    final bold = sans(weight: FontWeight.w600).copyWith(color: primary);
    return TextTheme(
      // Hero greeting.
      displayLarge: bold.copyWith(
        fontSize: 60,
        height: 1.1,
        letterSpacing: -1.5,
      ),
      // Section titles.
      displaySmall: regular.copyWith(
        fontSize: 32,
        height: 1.2,
        letterSpacing: -0.4,
      ),
      // Card titles.
      headlineSmall: medium.copyWith(fontSize: 24, height: 1.25),
      titleLarge: medium.copyWith(fontSize: 20, height: 1.3),
      titleMedium: bold.copyWith(fontSize: 17, height: 1.3),
      bodyLarge: regular.copyWith(fontSize: 20, height: 1.45),
      bodyMedium: regular.copyWith(
        fontSize: 16,
        height: 1.55,
        color: secondary,
      ),
      bodySmall: regular.copyWith(fontSize: 14, height: 1.5, color: muted),
      labelLarge: regular.copyWith(fontSize: 18, height: 1.2),
      labelMedium: regular.copyWith(fontSize: 17, height: 1.2),
      labelSmall: medium.copyWith(fontSize: 13, height: 1.3, color: secondary),
    );
  }
}
