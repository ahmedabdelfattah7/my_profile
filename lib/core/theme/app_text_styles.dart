import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

abstract final class AppTextStyles {
  /// Interface family. google_fonts registers one font file per weight, so
  /// pass the weight here: `copyWith(fontWeight:)` on an existing style would
  /// keep the regular file and fake the weight.
  static TextStyle sans({FontWeight weight = FontWeight.w400}) =>
      GoogleFonts.inter(fontWeight: weight);

  /// Partner family for indices, meta, tags and the terminal.
  static TextStyle mono() => GoogleFonts.jetBrainsMono();

  /// Display face for the name, section titles and key figures.
  static TextStyle display() =>
      GoogleFonts.bricolageGrotesque(fontWeight: FontWeight.w500);

  /// Every variant the app uses, for preloading.
  static List<TextStyle> get allVariants => [
    sans(),
    sans(weight: FontWeight.w500),
    sans(weight: FontWeight.w600),
    mono(),
    display(),
  ];

  static TextTheme textTheme({
    required Color primary,
    required Color secondary,
    required Color muted,
  }) {
    final regular = sans().copyWith(color: primary);
    final medium = sans(weight: FontWeight.w500).copyWith(color: primary);
    final display = AppTextStyles.display().copyWith(color: primary);
    return TextTheme(
      // Hero name.
      displayLarge: display.copyWith(
        fontSize: 96,
        height: 0.98,
        letterSpacing: -3.4,
      ),
      // Key figures.
      displayMedium: display.copyWith(
        fontSize: 56,
        height: 1,
        letterSpacing: -1.6,
      ),
      // Section titles.
      displaySmall: display.copyWith(
        fontSize: 48,
        height: 1.05,
        letterSpacing: -1.4,
      ),
      headlineSmall: medium.copyWith(
        fontSize: 24,
        height: 1.25,
        letterSpacing: -0.3,
      ),
      titleLarge: medium.copyWith(fontSize: 20, height: 1.3),
      titleMedium: medium.copyWith(fontSize: 16, height: 1.4),
      bodyLarge: regular.copyWith(fontSize: 18, height: 1.6, color: secondary),
      bodyMedium: regular.copyWith(fontSize: 15, height: 1.6, color: secondary),
      bodySmall: regular.copyWith(fontSize: 13, height: 1.5, color: muted),
      labelLarge: medium.copyWith(fontSize: 15),
      labelMedium: medium.copyWith(fontSize: 14),
      labelSmall: mono().copyWith(fontSize: 12, height: 1.4, color: muted),
    );
  }
}
