import 'package:ahmed_abdelfattah/core/constants/app_strings.dart';
import 'package:ahmed_abdelfattah/core/theme/app_colors.dart';
import 'package:ahmed_abdelfattah/core/theme/app_motion.dart';
import 'package:ahmed_abdelfattah/models/portfolio_section.dart';
import 'package:ahmed_abdelfattah/views/shared/highlight_text.dart';
import 'package:ahmed_abdelfattah/views/shared/social_links.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/// The floating, pill-shaped navigation bar pinned over the page.
class PillNavBar extends StatelessWidget {
  const PillNavBar({
    required this.activeSection,
    required this.onSelect,
    super.key,
  });

  final ValueListenable<PortfolioSection> activeSection;
  final ValueChanged<PortfolioSection> onSelect;

  /// Sections listed as links; Home is the name and Contact is the pill.
  static const List<PortfolioSection> links = [
    PortfolioSection.projects,
    PortfolioSection.services,
    PortfolioSection.experience,
    PortfolioSection.about,
  ];

  /// Height of the bar, so the page can keep content clear of it.
  static const double height = 72;

  /// Bar width the wide row (links, socials and Contact pill) needs at the
  /// default text size; it grows with the reader's text size.
  static const double _wideMinWidth = 1010;

  /// Below this the Contact pill moves into the menu.
  static const double _contactPillMinWidth = 400;

  Future<void> _openMenu(BuildContext context) async {
    const menuSections = [...links, PortfolioSection.contact];
    final section = await showModalBottomSheet<PortfolioSection>(
      context: context,
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final section in menuSections)
                ListTile(
                  title: Text(
                    section.label,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  onTap: () => Navigator.pop(context, section),
                ),
              const SizedBox(height: 8),
              const SocialLinks(),
            ],
          ),
        ),
      ),
    );
    if (section != null) onSelect(section);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textScaler = MediaQuery.textScalerOf(context);
    final wideMinWidth = textScaler.scale(_wideMinWidth);
    final contactPillMinWidth = textScaler.scale(_contactPillMinWidth);

    return SizedBox(
      height: height,
      child: DecoratedBox(
        decoration: const ShapeDecoration(
          color: AppColors.paper,
          shape: StadiumBorder(side: BorderSide()),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final wide = constraints.maxWidth >= wideMinWidth;
              final showContactPill =
                  constraints.maxWidth >= contactPillMinWidth;
              return Row(
                children: [
                  // Takes all the free space, so the name stays on one
                  // line whenever it fits.
                  Expanded(
                    child: Align(
                      alignment: AlignmentDirectional.centerStart,
                      // A button, so it takes keyboard focus and Enter.
                      child: TextButton(
                        onPressed: () => onSelect(PortfolioSection.home),
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.all(4),
                        ),
                        child: Semantics(
                          label: 'Back to top',
                          excludeSemantics: true,
                          child: HighlightText(
                            AppStrings.name,
                            color: AppColors.lime,
                            style: theme.textTheme.titleMedium,
                          ),
                        ),
                      ),
                    ),
                  ),
                  if (wide) ...[
                    for (final section in links)
                      _NavLink(
                        section: section,
                        activeSection: activeSection,
                        onSelect: onSelect,
                      ),
                    const SizedBox(width: 8),
                    const SocialLinks(),
                    const SizedBox(width: 8),
                  ],
                  if (showContactPill)
                    FilledButton(
                      onPressed: () => onSelect(PortfolioSection.contact),
                      child: const Text('Contact Me'),
                    ),
                  if (!wide)
                    IconButton(
                      tooltip: 'Menu',
                      onPressed: () => _openMenu(context),
                      icon: const Icon(Icons.menu_rounded),
                    ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _NavLink extends StatelessWidget {
  const _NavLink({
    required this.section,
    required this.activeSection,
    required this.onSelect,
  });

  final PortfolioSection section;
  final ValueListenable<PortfolioSection> activeSection;
  final ValueChanged<PortfolioSection> onSelect;

  @override
  Widget build(BuildContext context) {
    final label = Text(section.label);
    // Only this link rebuilds when the active section changes.
    return ValueListenableBuilder<PortfolioSection>(
      valueListenable: activeSection,
      child: label,
      builder: (context, active, child) {
        final isActive = active == section;
        return Semantics(
          selected: isActive,
          child: TextButton(
            onPressed: () => onSelect(section),
            style: TextButton.styleFrom(
              backgroundColor: isActive ? AppColors.butter : null,
              animationDuration: AppMotion.fast,
            ),
            child: child!,
          ),
        );
      },
    );
  }
}
