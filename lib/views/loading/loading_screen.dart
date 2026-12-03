import 'package:flutter/material.dart';

/// Shown for the moment it takes to load the fonts. Deliberately text-free:
/// text here would render in a fallback font.
class LoadingScreen extends StatelessWidget {
  const LoadingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ColoredBox(
      color: theme.scaffoldBackgroundColor,
      child: Center(
        child: Semantics(
          label: 'Loading portfolio',
          child: SizedBox.square(
            dimension: 24,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: theme.colorScheme.primary,
            ),
          ),
        ),
      ),
    );
  }
}
