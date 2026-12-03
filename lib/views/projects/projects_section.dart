import 'package:ahmed_abdelfattah/data/portfolio_data.dart';
import 'package:ahmed_abdelfattah/models/portfolio_section.dart';
import 'package:ahmed_abdelfattah/views/projects/widgets/project_group_panel.dart';
import 'package:ahmed_abdelfattah/views/shared/reveal.dart';
import 'package:ahmed_abdelfattah/views/shared/section_container.dart';
import 'package:flutter/material.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    const groups = PortfolioData.projectGroups;
    return SectionContainer(
      section: PortfolioSection.projects,
      title: 'Selected work',
      subtitle:
          'Production apps on the App Store and Google Play, grouped by the '
          'product they belong to.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final (i, group) in groups.indexed) ...[
            if (i > 0) const SizedBox(height: 24),
            Reveal(
              duration: const Duration(milliseconds: 1200),
              child: ProjectGroupPanel(group: group),
            ),
          ],
        ],
      ),
    );
  }
}
