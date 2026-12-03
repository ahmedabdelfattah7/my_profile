import 'package:ahmed_abdelfattah/data/portfolio_data.dart';
import 'package:ahmed_abdelfattah/models/skill_model.dart';
import 'package:flutter/material.dart';

/// The skills from the CV, written as the dependencies of a pubspec.yaml.
class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  static final List<_YamlLine> _lines = [
    const _YamlLine.comment('# Grouped as in my CV'),
    const _YamlLine.entry('name', value: 'ahmed_abdelfattah'),
    const _YamlLine.blank(),
    const _YamlLine.entry('dependencies'),
    for (final group in PortfolioData.skills)
      _YamlLine.entry(group.key, list: group.skills, indent: 1),
    const _YamlLine.blank(),
    const _YamlLine.entry('soft_skills', list: PortfolioData.softSkills),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final mono = theme.textTheme.labelSmall!.copyWith(
      fontSize: 13,
      height: 1.7,
    );

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _TabBar(style: mono),
          Padding(
            padding: const EdgeInsets.fromLTRB(0, 16, 20, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final (i, line) in _lines.indexed)
                  _NumberedLine(number: i + 1, line: line, style: mono),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TabBar extends StatelessWidget {
  const _TabBar({required this.style});

  final TextStyle style;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: colors.outlineVariant)),
      ),
      child: Row(
        children: [
          Container(
            height: 44,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(color: colors.primary, width: 2),
              ),
            ),
            child: Text(
              'pubspec.yaml',
              style: style.copyWith(fontSize: 12, color: colors.onSurface),
            ),
          ),
          const Spacer(),
          Padding(
            padding: const EdgeInsetsDirectional.only(end: 20),
            child: Text('YAML', style: style.copyWith(fontSize: 12)),
          ),
        ],
      ),
    );
  }
}

class _NumberedLine extends StatelessWidget {
  const _NumberedLine({
    required this.number,
    required this.line,
    required this.style,
  });

  final int number;
  final _YamlLine line;
  final TextStyle style;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final punctuation = TextStyle(color: colors.outline);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 48,
          child: ExcludeSemantics(
            child: Text(
              '$number',
              textAlign: TextAlign.end,
              style: style.copyWith(
                color: colors.outline.withValues(alpha: 0.6),
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ),
        ),
        const SizedBox(width: 20),
        Expanded(
          child: Padding(
            // Indent with padding, not spaces, so wrapped values hang.
            padding: EdgeInsetsDirectional.only(start: line.indent * 16),
            child: Text.rich(
              TextSpan(
                style: style.copyWith(color: colors.onSurface),
                children: switch (line) {
                  _YamlLine(comment: final comment?) => [
                    TextSpan(text: comment, style: punctuation),
                  ],
                  _YamlLine(key: final key?) => [
                    TextSpan(
                      text: key,
                      style: TextStyle(color: colors.secondary),
                    ),
                    TextSpan(text: ':', style: punctuation),
                    if (line.value case final value?) TextSpan(text: ' $value'),
                    if (line.list case final list?) ...[
                      TextSpan(text: ' [', style: punctuation),
                      for (final (i, item) in list.indexed) ...[
                        if (i > 0) TextSpan(text: ', ', style: punctuation),
                        TextSpan(text: item),
                      ],
                      TextSpan(text: ']', style: punctuation),
                    ],
                  ],
                  _ => const [TextSpan(text: '')],
                },
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// One line of the YAML: a comment, a blank line or a `key: value` entry.
@immutable
class _YamlLine {
  const _YamlLine.comment(String this.comment)
    : key = null,
      value = null,
      list = null,
      indent = 0;

  const _YamlLine.blank()
    : comment = null,
      key = null,
      value = null,
      list = null,
      indent = 0;

  const _YamlLine.entry(
    String this.key, {
    this.value,
    this.list,
    this.indent = 0,
  }) : comment = null;

  final String? comment;
  final String? key;
  final String? value;
  final List<String>? list;
  final int indent;
}

extension on SkillGroup {
  /// "CI/CD & DevOps" becomes `ci_cd_and_devops`.
  String get key => name
      .toLowerCase()
      .replaceAll('&', 'and')
      .replaceAll(RegExp('[^a-z0-9]+'), '_')
      .replaceAll(RegExp(r'^_|_$'), '');
}
