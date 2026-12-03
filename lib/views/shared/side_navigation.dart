import 'package:ahmed_abdelfattah/core/constants/app_strings.dart';
import 'package:ahmed_abdelfattah/models/portfolio_section.dart';
import 'package:ahmed_abdelfattah/views/shared/nav_item.dart';
import 'package:ahmed_abdelfattah/views/shared/social_links.dart';
import 'package:ahmed_abdelfattah/views/shared/theme_toggle_button.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/// Section navigation: a permanent sidebar on wide windows, the drawer
/// content on narrow ones.
class SideNavigation extends StatelessWidget {
  const SideNavigation({
    required this.activeSection,
    required this.onSelect,
    super.key,
  });

  static const double width = 256;

  final ValueListenable<PortfolioSection> activeSection;
  final ValueChanged<PortfolioSection> onSelect;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SizedBox(
      width: width,
      child: DecoratedBox(
        decoration: BoxDecoration(
          border: BorderDirectional(
            end: BorderSide(color: theme.colorScheme.outlineVariant),
          ),
        ),
        child: SafeArea(
          right: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 32, 16, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wordmark(onTap: () => onSelect(PortfolioSection.home)),
                const SizedBox(height: 40),
                Expanded(
                  child: SingleChildScrollView(
                    child: ValueListenableBuilder<PortfolioSection>(
                      valueListenable: activeSection,
                      builder: (context, active, _) => Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const _TreeRoot(),
                          for (final section in PortfolioSection.values)
                            NavItem(
                              section: section,
                              isActive: section == active,
                              isLast: section == PortfolioSection.values.last,
                              onTap: () => onSelect(section),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
                const Divider(),
                const SizedBox(height: 12),
                const Row(
                  children: [
                    Expanded(
                      child: Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: FittedBox(child: SocialLinks()),
                      ),
                    ),
                    ThemeToggleButton(),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// The tree's root node, named after the app widget.
class _TreeRoot extends StatelessWidget {
  const _TreeRoot();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ExcludeSemantics(
      child: SizedBox(
        height: 28,
        child: Row(
          children: [
            Icon(
              Icons.expand_more_rounded,
              size: 18,
              color: theme.colorScheme.outline,
            ),
            const SizedBox(width: 4),
            Text('PortfolioApp', style: theme.textTheme.labelSmall),
          ],
        ),
      ),
    );
  }
}

/// The name and role, used as the home link.
class Wordmark extends StatelessWidget {
  const Wordmark({required this.onTap, super.key});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Semantics(
      link: true,
      label: '${AppStrings.name}, back to top',
      excludeSemantics: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(AppStrings.name, style: theme.textTheme.titleMedium),
            const SizedBox(height: 4),
            Text('Flutter Developer', style: theme.textTheme.bodySmall),
          ],
        ),
      ),
    );
  }
}
