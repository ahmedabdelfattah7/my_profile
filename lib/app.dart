import 'package:ahmed_abdelfattah/controllers/loading_controller.dart';
import 'package:ahmed_abdelfattah/controllers/theme_controller.dart';
import 'package:ahmed_abdelfattah/core/constants/app_strings.dart';
import 'package:ahmed_abdelfattah/core/router/app_router.dart';
import 'package:ahmed_abdelfattah/core/theme/app_motion.dart';
import 'package:ahmed_abdelfattah/core/theme/app_theme.dart';
import 'package:ahmed_abdelfattah/views/loading/loading_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PortfolioApp extends ConsumerWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeControllerProvider);

    return MaterialApp.router(
      title: '${AppStrings.name} · Flutter Developer',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: themeMode,
      routerConfig: appRouter,
      builder: (context, child) => _ReadyGate(child: child),
    );
  }
}

/// Cross-fades from the loader to the app once the fonts are ready. Only
/// this widget listens to the ready state.
class _ReadyGate extends ConsumerWidget {
  const _ReadyGate({required this.child});

  final Widget? child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isReady = !ref.watch(appReadyProvider).isLoading;
    return AnimatedSwitcher(
      duration: AppMotion.enter,
      switchInCurve: AppMotion.ease,
      child: isReady
          ? KeyedSubtree(
              key: const ValueKey('app'),
              child: child ?? const SizedBox.shrink(),
            )
          : const LoadingScreen(key: ValueKey('loading')),
    );
  }
}
