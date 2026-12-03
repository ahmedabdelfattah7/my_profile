import 'package:ahmed_abdelfattah/models/experience_model.dart';
import 'package:ahmed_abdelfattah/utils/responsive_helper.dart';
import 'package:ahmed_abdelfattah/views/shared/reveal.dart';
import 'package:flutter/material.dart';

/// One role with its part of the graph drawn alongside.
class ExperienceTile extends StatelessWidget {
  const ExperienceTile({
    required this.experience,
    required this.isFirst,
    required this.isLast,
    super.key,
  });

  final ExperienceModel experience;
  final bool isFirst;
  final bool isLast;

  static const double _graphWidth = 16;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        PositionedDirectional(
          start: 0,
          top: 0,
          bottom: 0,
          width: _graphWidth,
          child: CustomPaint(
            painter: _GraphPainter(
              progress: Reveal.animationOf(context),
              lineAbove: !isFirst,
              lineBelow: !isLast,
              isCurrent: experience.isCurrent,
              lineColor: colors.outline.withValues(alpha: 0.45),
              nodeColor: colors.tertiary,
              holeColor: Theme.of(context).scaffoldBackgroundColor,
            ),
          ),
        ),
        Padding(
          padding: EdgeInsetsDirectional.only(
            start: _graphWidth + 20,
            bottom: isLast ? 0 : 56,
          ),
          child: ExperienceDetails(experience: experience),
        ),
      ],
    );
  }
}

class _GraphPainter extends CustomPainter {
  _GraphPainter({
    required this.progress,
    required this.lineAbove,
    required this.lineBelow,
    required this.isCurrent,
    required this.lineColor,
    required this.nodeColor,
    required this.holeColor,
  }) : super(repaint: progress);

  /// Entrance progress: the line draws downwards and the node pops in.
  final Animation<double> progress;
  final bool lineAbove;
  final bool lineBelow;
  final bool isCurrent;
  final Color lineColor;
  final Color nodeColor;
  final Color holeColor;

  static const double _x = 7;

  /// Vertical centre of the company name.
  static const double _nodeY = 14;
  static const double _nodeRadius = 6;

  @override
  void paint(Canvas canvas, Size size) {
    final t = progress.value;
    if (t == 0) return;
    final line = Paint()
      ..color = lineColor
      ..strokeWidth = 1.5;
    final reach = size.height * t;
    if (lineAbove) {
      canvas.drawLine(
        const Offset(_x, 0),
        Offset(_x, reach.clamp(0, _nodeY)),
        line,
      );
    }
    if (lineBelow && reach > _nodeY) {
      canvas.drawLine(const Offset(_x, _nodeY), Offset(_x, reach), line);
    }

    const center = Offset(_x, _nodeY);
    final radius =
        _nodeRadius * Curves.easeOutBack.transform((t * 3).clamp(0, 1));
    if (radius <= 0) return;
    if (isCurrent) {
      canvas.drawCircle(center, radius, Paint()..color = nodeColor);
    } else {
      canvas
        ..drawCircle(center, radius, Paint()..color = holeColor)
        ..drawCircle(
          center,
          radius - 1,
          Paint()
            ..color = lineColor.withValues(alpha: 1)
            ..strokeWidth = 2
            ..style = PaintingStyle.stroke,
        );
    }
  }

  @override
  bool shouldRepaint(_GraphPainter oldDelegate) =>
      progress != oldDelegate.progress ||
      lineAbove != oldDelegate.lineAbove ||
      lineBelow != oldDelegate.lineBelow ||
      isCurrent != oldDelegate.isCurrent ||
      lineColor != oldDelegate.lineColor ||
      nodeColor != oldDelegate.nodeColor ||
      holeColor != oldDelegate.holeColor;
}

/// Header and highlights of a role. Also used for volunteering.
class ExperienceDetails extends StatelessWidget {
  const ExperienceDetails({required this.experience, super.key});

  final ExperienceModel experience;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final period = switch (experience.period) {
      final text? => Text(
        text,
        style: theme.textTheme.labelSmall?.copyWith(
          fontFeatures: const [FontFeature.tabularFigures()],
        ),
      ),
      null => null,
    };
    final subtitle = [
      experience.role,
      if (experience.location != null) experience.location!,
    ].join(' · ');

    final heading = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(experience.company, style: theme.textTheme.titleLarge),
        const SizedBox(height: 4),
        Text(subtitle, style: theme.textTheme.bodyMedium),
      ],
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (period == null)
          heading
        else if (context.isCompact) ...[
          period,
          const SizedBox(height: 8),
          heading,
        ] else
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: heading),
              const SizedBox(width: 24),
              Padding(padding: const EdgeInsets.only(top: 6), child: period),
            ],
          ),
        const SizedBox(height: 16),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final highlight in experience.highlights)
                _Highlight(text: highlight),
            ],
          ),
        ),
      ],
    );
  }
}

class _Highlight extends StatelessWidget {
  const _Highlight({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 10),
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: theme.colorScheme.outline,
                shape: BoxShape.circle,
              ),
              child: const SizedBox.square(dimension: 4),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(child: Text(text, style: theme.textTheme.bodyMedium)),
        ],
      ),
    );
  }
}
