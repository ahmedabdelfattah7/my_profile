import 'dart:ui' as ui;

import 'package:flutter/material.dart';

/// A fixed, faint dot grid behind the scrolling content.
class TechBackground extends StatelessWidget {
  const TechBackground({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    return RepaintBoundary(
      child: CustomPaint(
        painter: _DotGridPainter(
          color: theme.colorScheme.onSurface.withValues(
            alpha: isDark ? 0.06 : 0.08,
          ),
        ),
      ),
    );
  }
}

class _DotGridPainter extends CustomPainter {
  _DotGridPainter({required this.color});

  final Color color;

  static const double _spacing = 32;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;

    final points = <Offset>[
      for (var x = _spacing / 2; x < size.width; x += _spacing)
        for (var y = _spacing / 2; y < size.height; y += _spacing) Offset(x, y),
    ];
    canvas.drawPoints(ui.PointMode.points, points, paint);
  }

  @override
  bool shouldRepaint(_DotGridPainter oldDelegate) => oldDelegate.color != color;
}
