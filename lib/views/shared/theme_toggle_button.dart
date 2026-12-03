import 'package:ahmed_abdelfattah/controllers/theme_controller.dart';
import 'package:ahmed_abdelfattah/core/theme/app_motion.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ThemeToggleButton extends ConsumerWidget {
  const ThemeToggleButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = ref.watch(themeControllerProvider) == ThemeMode.dark;

    return IconButton(
      tooltip: isDark ? 'Switch to light theme' : 'Switch to dark theme',
      onPressed: () => ref.read(themeControllerProvider.notifier).toggleTheme(),
      icon: AnimatedSwitcher(
        duration: AppMotion.fast,
        switchInCurve: AppMotion.ease,
        transitionBuilder: (child, animation) => RotationTransition(
          turns: Tween<double>(begin: 0.75, end: 1).animate(animation),
          child: FadeTransition(opacity: animation, child: child),
        ),
        child: Icon(
          isDark ? Icons.dark_mode_outlined : Icons.light_mode_outlined,
          key: ValueKey(isDark),
          size: 20,
        ),
      ),
    );
  }
}
