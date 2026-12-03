import 'package:ahmed_abdelfattah/data/portfolio_data.dart';
import 'package:ahmed_abdelfattah/models/portfolio_section.dart';
import 'package:ahmed_abdelfattah/views/experience/widgets/experience_tile.dart';
import 'package:ahmed_abdelfattah/views/shared/reveal.dart';
import 'package:ahmed_abdelfattah/views/shared/section_container.dart';
import 'package:flutter/material.dart';

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    const entries = PortfolioData.experience;
    return SectionContainer(
      section: PortfolioSection.experience,
      title: "Where I've worked",
      subtitle:
          'Production Flutter work across healthcare, e-commerce and '
          'productivity, from client projects to core product teams.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final (i, entry) in entries.indexed)
            Reveal(
              duration: const Duration(milliseconds: 1200),
              child: ExperienceTile(
                experience: entry,
                isFirst: i == 0,
                isLast: i == entries.length - 1,
              ),
            ),
        ],
      ),
    );
  }
}
