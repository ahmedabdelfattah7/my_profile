import 'package:flutter/widgets.dart';

/// Window size classes. Defined once; widgets that only need the space
/// they are given should use `LayoutBuilder` instead.
enum WindowSize {
  compact,
  medium,
  expanded;

  static const double mediumMin = 720;

  /// From here the side navigation is shown permanently.
  static const double expandedMin = 1100;

  static WindowSize of(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    if (width >= expandedMin) return WindowSize.expanded;
    if (width >= mediumMin) return WindowSize.medium;
    return WindowSize.compact;
  }
}

extension ResponsiveContext on BuildContext {
  WindowSize get windowSize => WindowSize.of(this);
  bool get isCompact => windowSize == WindowSize.compact;
  bool get isExpanded => windowSize == WindowSize.expanded;

  /// Picks a value for the current window size. [medium] falls back to
  /// [expanded].
  T responsive<T>({required T compact, required T expanded, T? medium}) {
    return switch (windowSize) {
      WindowSize.compact => compact,
      WindowSize.medium => medium ?? expanded,
      WindowSize.expanded => expanded,
    };
  }

  /// Side gutter of the page content.
  double get pagePadding => responsive(compact: 20, medium: 40, expanded: 64);

  /// Vertical space around each section.
  double get sectionSpacing =>
      responsive(compact: 64, medium: 96, expanded: 128);
}
