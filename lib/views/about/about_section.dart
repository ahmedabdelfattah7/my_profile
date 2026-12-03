import 'package:ahmed_abdelfattah/core/constants/app_strings.dart';
import 'package:ahmed_abdelfattah/models/portfolio_section.dart';
import 'package:ahmed_abdelfattah/views/about/widgets/profile_section.dart';
import 'package:ahmed_abdelfattah/views/about/widgets/skills_section.dart';
import 'package:ahmed_abdelfattah/views/shared/reveal.dart';
import 'package:ahmed_abdelfattah/views/shared/section_container.dart';
import 'package:flutter/material.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  static const double _twoColumnMinWidth = 880;

  @override
  Widget build(BuildContext context) {
    return SectionContainer(
      section: PortfolioSection.about,
      title: 'About me',
      child: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth >= _twoColumnMinWidth) {
            return const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(width: 320, child: Reveal(child: ProfileSection())),
                SizedBox(width: 64),
                Expanded(
                  child: Reveal(
                    delay: Duration(milliseconds: 60),
                    child: _SummaryAndSkills(),
                  ),
                ),
              ],
            );
          }
          return const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Reveal(child: ProfileSection()),
              SizedBox(height: 48),
              Reveal(child: _SummaryAndSkills()),
            ],
          );
        },
      ),
    );
  }
}

class _SummaryAndSkills extends StatelessWidget {
  const _SummaryAndSkills();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: Text(
            AppStrings.summary,
            style: theme.textTheme.bodyLarge?.copyWith(
              color: theme.colorScheme.onSurface,
            ),
          ),
        ),
        const SizedBox(height: 48),
        const SkillsSection(),
      ],
    );
  }
}
