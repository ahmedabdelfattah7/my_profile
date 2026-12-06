import 'package:ahmed_abdelfattah/core/theme/app_colors.dart';
import 'package:ahmed_abdelfattah/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

/// One light theme. Colour roles:
/// - `primary` / `onPrimary`: the black pill of the main action.
/// - `onSurface` / `onSurfaceVariant` / `outline`: primary, secondary and
///   muted text.
/// - `outlineVariant`: the black 1px outline of cards and pills.
abstract final class AppTheme {
  // Built once: a getter would rebuild ThemeData on every app build.
  static final ThemeData light = _build();

  static ThemeData _build() {
    const colorScheme = ColorScheme(
      brightness: Brightness.light,
      primary: AppColors.ink,
      onPrimary: AppColors.paper,
      secondary: AppColors.butter,
      onSecondary: AppColors.ink,
      tertiary: AppColors.lime,
      onTertiary: AppColors.ink,
      error: Color(0xFFC62828),
      onError: AppColors.paper,
      surface: AppColors.paper,
      onSurface: AppColors.ink,
      onSurfaceVariant: AppColors.inkSoft,
      outline: AppColors.inkMuted,
      outlineVariant: AppColors.ink,
    );
    final textTheme = AppTextStyles.textTheme(
      primary: AppColors.ink,
      secondary: AppColors.inkSoft,
      muted: AppColors.inkMuted,
    );
    const pill = StadiumBorder();
    const pillPadding = EdgeInsets.symmetric(horizontal: 22, vertical: 14);

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.paper,
      canvasColor: AppColors.paper,
      textTheme: textTheme,
      splashFactory: InkSparkle.splashFactory,
      hoverColor: AppColors.ink.withValues(alpha: 0.05),
      focusColor: AppColors.sky.withValues(alpha: 0.6),
      dividerTheme: const DividerThemeData(
        color: AppColors.ink,
        thickness: 1,
        space: 1,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.ink,
          foregroundColor: AppColors.paper,
          minimumSize: const Size(0, 48),
          padding: pillPadding,
          shape: pill,
          textStyle: textTheme.labelLarge,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.ink,
          backgroundColor: AppColors.paper,
          minimumSize: const Size(0, 48),
          padding: pillPadding,
          shape: pill,
          side: const BorderSide(),
          textStyle: textTheme.labelLarge,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.ink,
          shape: pill,
          textStyle: textTheme.labelMedium,
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(foregroundColor: AppColors.ink),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: AppColors.paper,
        showDragHandle: true,
      ),
      tooltipTheme: TooltipThemeData(
        waitDuration: const Duration(milliseconds: 400),
        textStyle: textTheme.bodySmall?.copyWith(color: AppColors.paper),
        decoration: BoxDecoration(
          color: AppColors.ink,
          borderRadius: BorderRadius.circular(6),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.ink,
        contentTextStyle: textTheme.labelMedium?.copyWith(
          color: AppColors.paper,
        ),
        shape: const StadiumBorder(),
        width: 320,
      ),
      scrollbarTheme: ScrollbarThemeData(
        thickness: const WidgetStatePropertyAll(6),
        radius: const Radius.circular(3),
        thumbColor: WidgetStatePropertyAll(
          AppColors.ink.withValues(alpha: 0.3),
        ),
      ),
    );
  }
}
