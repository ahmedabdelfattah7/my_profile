import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:ahmed_abdelfattah/core/theme/app_colors.dart';
import 'package:ahmed_abdelfattah/views/shared/reveal.dart';
import 'package:flutter/material.dart';

/// A hand-drawn four-point sparkle, used as decoration. Inside a [Reveal]
/// it pops and spins in just after its surroundings.
class Sparkle extends StatelessWidget {
  const Sparkle({required this.color, this.size = 36, super.key});

  final Color color;
  final double size;

  static const Curve _pop = Interval(0.35, 1, curve: Curves.easeOutBack);

  @override
  Widget build(BuildContext context) {
    final progress = Reveal.animationOf(context);
    return ExcludeSemantics(
      child: IgnorePointer(
        child: AnimatedBuilder(
          animation: progress,
          child: CustomPaint(
            size: Size.square(size),
            painter: _SparklePainter(color),
          ),
          builder: (context, child) {
            final t = _pop.transform(progress.value);
            if (t == 1) return child!;
            return Transform.rotate(
              angle: (1 - t) * -math.pi / 2,
              child: Transform.scale(scale: t, child: child),
            );
          },
        ),
      ),
    );
  }
}

class _SparklePainter extends CustomPainter {
  const _SparklePainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r = size.shortestSide / 2;
    // Points on the axes, joined by curves pulled towards the centre.
    final top = c.translate(0, -r);
    final right = c.translate(r, 0);
    final bottom = c.translate(0, r);
    final left = c.translate(-r, 0);
    final path = Path()
      ..moveTo(top.dx, top.dy)
      ..quadraticBezierTo(c.dx, c.dy, right.dx, right.dy)
      ..quadraticBezierTo(c.dx, c.dy, bottom.dx, bottom.dy)
      ..quadraticBezierTo(c.dx, c.dy, left.dx, left.dy)
      ..quadraticBezierTo(c.dx, c.dy, top.dx, top.dy)
      ..close();
    canvas.drawPath(
      path,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = r * 0.16
        ..strokeJoin = StrokeJoin.round,
    );
  }

  @override
  bool shouldRepaint(_SparklePainter oldDelegate) => color != oldDelegate.color;
}

/// Which way a [DoodleArrow] curls.
enum ArrowCurl { right, left }

/// A hand-drawn arrow curving down into the section below a title. Inside
/// a [Reveal] it draws itself, line first and then the head.
class DoodleArrow extends StatelessWidget {
  const DoodleArrow({this.curl = ArrowCurl.right, super.key});

  final ArrowCurl curl;

  @override
  Widget build(BuildContext context) {
    final arrow = CustomPaint(
      size: const Size(52, 44),
      painter: _ArrowPainter(Reveal.animationOf(context)),
    );
    return ExcludeSemantics(
      child: curl == ArrowCurl.right
          ? arrow
          : Transform.flip(flipX: true, child: arrow),
    );
  }
}

class _ArrowPainter extends CustomPainter {
  _ArrowPainter(this.progress) : super(repaint: progress);

  /// How far the arrow is drawn, from 0 to 1.
  final Animation<double> progress;

  /// Length of each side of the head, and its angle off the line.
  static const double _headLength = 10;
  static const double _headAngle = 0.5;

  static const Curve _line = Interval(0, 0.8, curve: Curves.easeInOut);
  static const Curve _head = Interval(0.75, 1, curve: Curves.easeOut);

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final control = Offset(w * 0.45, h * 0.9);
    final end = Offset(w * 0.9, h * 0.78);
    final paint = Paint()
      ..color = AppColors.ink
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final curve = Path()
      ..moveTo(w * 0.12, h * 0.04)
      ..cubicTo(w * 0.05, h * 0.55, control.dx, control.dy, end.dx, end.dy);
    final drawn = _line.transform(progress.value);
    if (drawn == 1) {
      canvas.drawPath(curve, paint);
    } else if (drawn > 0) {
      final metric = curve.computeMetrics().first;
      canvas.drawPath(metric.extractPath(0, metric.length * drawn), paint);
    }

    final head = _head.transform(progress.value);
    if (head == 0) return;
    // The head follows the direction the curve arrives in, which is the
    // line from its last control point to its end.
    final back = control - end;
    final backAngle = math.atan2(back.dy, back.dx);
    Offset side(double turn) =>
        end + Offset.fromDirection(backAngle + turn, _headLength * head);
    final left = side(_headAngle);
    final right = side(-_headAngle);
    canvas.drawPath(
      Path()
        ..moveTo(left.dx, left.dy)
        ..lineTo(end.dx, end.dy)
        ..lineTo(right.dx, right.dy),
      paint,
    );
  }

  @override
  bool shouldRepaint(_ArrowPainter oldDelegate) =>
      progress != oldDelegate.progress;
}

/// The faint dotted grid behind the whole page.
class DotGridBackground extends StatelessWidget {
  const DotGridBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return const RepaintBoundary(
      child: CustomPaint(painter: _DotGridPainter(), size: Size.infinite),
    );
  }
}

class _DotGridPainter extends CustomPainter {
  const _DotGridPainter();

  static const double _gap = 22;

  @override
  void paint(Canvas canvas, Size size) {
    final points = <Offset>[
      for (var y = _gap / 2; y < size.height; y += _gap)
        for (var x = _gap / 2; x < size.width; x += _gap) Offset(x, y),
    ];
    canvas.drawPoints(
      ui.PointMode.points,
      points,
      Paint()
        ..color = AppColors.gridDot
        ..strokeWidth = 2.5
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(_DotGridPainter oldDelegate) => false;
}
