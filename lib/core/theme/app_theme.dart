import 'package:ahmed_abdelfattah/core/theme/app_colors.dart';
import 'package:ahmed_abdelfattah/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

/// Colour roles used across the app:
/// - `primary` / `onPrimary`: the gold fill of the main action.
/// - `secondary`: accent used as text or ink (indices, active nav).
/// - `tertiary`: the "live" status dot of current roles.
/// - `onSurface` / `onSurfaceVariant` / `outline`: primary, secondary and
///   muted text.
/// - `outlineVariant`: hairline borders.
/// - `surfaceContainerHighest`: raised surfaces such as tags and hover.
abstract final class AppTheme {
  // Built once: theme getters used to rebuild ThemeData on every app build.
  static final ThemeData light = _build(
    brightness: Brightness.light,
    background: AppColors.lightBackground,
    surface: AppColors.lightSurface,
    raised: AppColors.lightRaised,
    text: AppColors.lightText,
    textSecondary: AppColors.lightTextSecondary,
    textMuted: AppColors.lightTextMuted,
    accent: AppColors.gold,
    accentInk: AppColors.goldInk,
    positive: AppColors.lightPositive,
  );

  static final ThemeData dark = _build(
    brightness: Brightness.dark,
    background: AppColors.darkBackground,
    surface: AppColors.darkSurface,
    raised: AppColors.darkRaised,
    text: AppColors.darkText,
    textSecondary: AppColors.darkTextSecondary,
    textMuted: AppColors.darkTextMuted,
    accent: AppColors.goldOnDark,
    accentInk: AppColors.goldOnDark,
    positive: AppColors.darkPositive,
  );

  static ThemeData _build({
    required Brightness brightness,
    required Color background,
    required Color surface,
    required Color raised,
    required Color text,
    required Color textSecondary,
    required Color textMuted,
    required Color accent,
    required Color accentInk,
    required Color positive,
  }) {
    final hairline = text.withValues(alpha: 0.1);
    final colorScheme = ColorScheme(
      brightness: brightness,
      primary: accent,
      onPrimary: AppColors.lightText,
      secondary: accentInk,
      onSecondary: background,
      tertiary: positive,
      onTertiary: background,
      error: const Color(0xFFDC2626),
      onError: Colors.white,
      surface: surface,
      onSurface: text,
      onSurfaceVariant: textSecondary,
      surfaceContainerHighest: raised,
      outline: textMuted,
      outlineVariant: hairline,
    );
    final textTheme = AppTextStyles.textTheme(
      primary: text,
      secondary: textSecondary,
      muted: textMuted,
    );
    final controlShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(10),
    );
    const controlPadding = EdgeInsets.symmetric(horizontal: 20, vertical: 16);

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: background,
      canvasColor: background,
      textTheme: textTheme,
      splashFactory: InkSparkle.splashFactory,
      hoverColor: text.withValues(alpha: 0.04),
      focusColor: accent.withValues(alpha: 0.24),
      dividerTheme: DividerThemeData(color: hairline, thickness: 1, space: 1),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: accent,
          foregroundColor: AppColors.lightText,
          minimumSize: const Size(0, 48),
          padding: controlPadding,
          shape: controlShape,
          textStyle: textTheme.labelLarge,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: text,
          minimumSize: const Size(0, 48),
          padding: controlPadding,
          shape: controlShape,
          side: BorderSide(color: text.withValues(alpha: 0.16)),
          textStyle: textTheme.labelLarge,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: text,
          shape: controlShape,
          textStyle: textTheme.labelMedium,
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(foregroundColor: textSecondary),
      ),
      drawerTheme: DrawerThemeData(
        backgroundColor: background,
        width: 288,
        shape: const RoundedRectangleBorder(),
      ),
      tooltipTheme: TooltipThemeData(
        waitDuration: const Duration(milliseconds: 400),
        textStyle: textTheme.bodySmall?.copyWith(color: background),
        decoration: BoxDecoration(
          color: text,
          borderRadius: BorderRadius.circular(6),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: text,
        contentTextStyle: textTheme.labelMedium?.copyWith(color: background),
        shape: controlShape,
        width: 320,
      ),
      scrollbarTheme: ScrollbarThemeData(
        thickness: const WidgetStatePropertyAll(6),
        radius: const Radius.circular(3),
        thumbColor: WidgetStatePropertyAll(text.withValues(alpha: 0.24)),
      ),
    );
  }
}
