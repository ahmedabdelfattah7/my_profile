import 'package:ahmed_abdelfattah/models/portfolio_section.dart';
import 'package:ahmed_abdelfattah/utils/responsive_helper.dart';
import 'package:ahmed_abdelfattah/views/shared/reveal.dart';
import 'package:flutter/material.dart';

/// Vertical rhythm and the numbered header shared by every content section.
class SectionContainer extends StatelessWidget {
  const SectionContainer({
    required this.section,
    required this.title,
    required this.child,
    this.subtitle,
    super.key,
  });

  final PortfolioSection section;
  final String title;
  final String? subtitle;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final spacing = context.sectionSpacing / 2;
    final titleStyle = theme.textTheme.displaySmall?.copyWith(
      fontSize: context.responsive<double>(compact: 38, expanded: 48),
    );

    return Padding(
      padding: EdgeInsets.symmetric(vertical: spacing),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Reveal(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SectionIndex(section: section),
                const SizedBox(height: 12),
                Semantics(
                  header: true,
                  child: Text(title, style: titleStyle),
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: 12),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 640),
                    child: Text(subtitle!, style: theme.textTheme.bodyLarge),
                  ),
                ],
              ],
            ),
          ),
          SizedBox(
            height: context.responsive<double>(compact: 32, expanded: 48),
          ),
          child,
        ],
      ),
    );
  }
}

/// The mono "02 · Projects" marker, the portfolio's signature detail.
class SectionIndex extends StatelessWidget {
  const SectionIndex({required this.section, super.key});

  final PortfolioSection section;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.textTheme.labelSmall;
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: section.number,
            style: style?.copyWith(color: theme.colorScheme.secondary),
          ),
          TextSpan(text: '  /  ${section.label}', style: style),
        ],
      ),
    );
  }
}
