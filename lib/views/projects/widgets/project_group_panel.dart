import 'package:ahmed_abdelfattah/models/project_model.dart';
import 'package:ahmed_abdelfattah/views/projects/widgets/project_row.dart';
import 'package:ahmed_abdelfattah/views/shared/reveal.dart';
import 'package:flutter/material.dart';

/// One product family: its name, what it is and its key figure on one side,
/// the apps on the other.
class ProjectGroupPanel extends StatelessWidget {
  const ProjectGroupPanel({required this.group, super.key});

  final ProjectGroup group;

  static const double _splitMinWidth = 820;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final split = constraints.maxWidth >= _splitMinWidth;
          final padding = split ? 36.0 : 24.0;
          final rows = Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final (i, project) in group.projects.indexed)
                ProjectRow(
                  project: project,
                  showDivider: i < group.projects.length - 1,
                ),
            ],
          );

          if (split) {
            return Padding(
              padding: EdgeInsets.all(padding),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(width: 280, child: _GroupInfo(group: group)),
                  const SizedBox(width: 48),
                  Expanded(child: rows),
                ],
              ),
            );
          }
          return Padding(
            padding: EdgeInsets.fromLTRB(padding, padding, padding, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _GroupInfo(group: group),
                const SizedBox(height: 8),
                rows,
              ],
            ),
          );
        },
      ),
    );
  }
}

class _GroupInfo extends StatelessWidget {
  const _GroupInfo({required this.group});

  final ProjectGroup group;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final count = group.projects.length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$count ${count == 1 ? 'app' : 'apps'}',
          style: theme.textTheme.labelSmall,
        ),
        const SizedBox(height: 12),
        Semantics(
          header: true,
          child: Text(
            group.name,
            style: theme.textTheme.displaySmall?.copyWith(fontSize: 40),
          ),
        ),
        const SizedBox(height: 12),
        Text(group.summary, style: theme.textTheme.bodyMedium),
        if (group.figure != null) ...[
          const SizedBox(height: 28),
          MergeSemantics(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _CountUp(
                  text: group.figure!,
                  style: theme.textTheme.displayMedium?.copyWith(
                    color: theme.colorScheme.secondary,
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
                const SizedBox(height: 4),
                Text(group.figureLabel ?? '', style: theme.textTheme.bodySmall),
              ],
            ),
          ),
        ],
        const SizedBox(height: 16),
      ],
    );
  }
}

/// Counts the number in [text] up from zero as the panel enters, keeping
/// any prefix and suffix: "30,000+" runs 0+ … 30,000+.
class _CountUp extends StatelessWidget {
  const _CountUp({required this.text, this.style});

  final String text;
  final TextStyle? style;

  static final RegExp _pattern = RegExp(r'^(\D*)([\d,]+)(.*)$');

  @override
  Widget build(BuildContext context) {
    final match = _pattern.firstMatch(text);
    final target = int.tryParse(match?.group(2)?.replaceAll(',', '') ?? '');
    if (match == null || target == null) return Text(text, style: style);

    final progress = Reveal.animationOf(context);
    return Semantics(
      label: text,
      excludeSemantics: true,
      child: AnimatedBuilder(
        animation: progress,
        builder: (context, _) => Text(
          '${match.group(1)}${_grouped((target * progress.value).round())}'
          '${match.group(3)}',
          style: style,
        ),
      ),
    );
  }

  static String _grouped(int value) => value.toString().replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+(?!\d))'),
    (_) => ',',
  );
}
