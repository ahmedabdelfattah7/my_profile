import 'package:ahmed_abdelfattah/core/theme/app_colors.dart';
import 'package:ahmed_abdelfattah/data/portfolio_data.dart';
import 'package:ahmed_abdelfattah/models/project_model.dart';
import 'package:ahmed_abdelfattah/views/projects/widgets/project_card.dart';
import 'package:ahmed_abdelfattah/views/shared/reveal.dart';
import 'package:ahmed_abdelfattah/views/shared/section_container.dart';
import 'package:flutter/material.dart';

/// Featured apps as a row of tilted cards; the rest open below on demand.
class ProjectsSection extends StatefulWidget {
  const ProjectsSection({super.key});

  @override
  State<ProjectsSection> createState() => _ProjectsSectionState();
}

class _ProjectsSectionState extends State<ProjectsSection> {
  static final List<ProjectModel> _featured = [
    for (final project in PortfolioData.projects)
      if (project.isFeatured) project,
  ];
  static final List<ProjectModel> _more = [
    for (final project in PortfolioData.projects)
      if (!project.isFeatured) project,
  ];

  bool _showAll = false;

  @override
  Widget build(BuildContext context) {
    return SectionContainer(
      title: 'Featured projects',
      child: Column(
        children: [
          _CardGrid(projects: _featured, offset: 0),
          AnimatedSize(
            duration: const Duration(milliseconds: 450),
            curve: Curves.easeOutCubic,
            alignment: Alignment.topCenter,
            child: _showAll
                ? Padding(
                    padding: const EdgeInsets.only(top: 40),
                    child: _CardGrid(projects: _more, offset: _featured.length),
                  )
                : const SizedBox(width: double.infinity),
          ),
          if (_more.isNotEmpty) ...[
            const SizedBox(height: 40),
            OutlinedButton(
              onPressed: () => setState(() => _showAll = !_showAll),
              child: Text(
                _showAll ? 'Show fewer projects' : 'Check more projects',
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Cards in rows of equal height: three, two or one per row.
class _CardGrid extends StatelessWidget {
  const _CardGrid({required this.projects, required this.offset});

  final List<ProjectModel> projects;

  /// Index of the first card in the whole list, so colours and tilts keep
  /// cycling across grids.
  final int offset;

  static const List<double> _tilts = [-2.5, 2, -1.5, 2.5, -2, 1.5];
  static const double _gap = 28;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final perRow = width >= 900 ? 3 : (width >= 600 ? 2 : 1);
        final cardWidth = (width - _gap * (perRow - 1)) / perRow;
        final rows = <List<int>>[
          for (var start = 0; start < projects.length; start += perRow)
            [
              for (var i = start; i < start + perRow; i++)
                if (i < projects.length) i,
            ],
        ];

        return Column(
          children: [
            for (final (r, row) in rows.indexed) ...[
              if (r > 0) const SizedBox(height: _gap),
              IntrinsicHeight(
                // A short last row keeps the card width and is centred.
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (final (slot, index) in row.indexed) ...[
                      if (slot > 0) const SizedBox(width: _gap),
                      SizedBox(width: cardWidth, child: _card(index, slot)),
                    ],
                  ],
                ),
              ),
            ],
          ],
        );
      },
    );
  }

  Widget _card(int index, int slot) {
    final n = offset + index;
    return Reveal(
      delay: Duration(milliseconds: 80 * slot),
      child: ProjectCard(
        project: projects[index],
        color: AppColors.pastels[n % AppColors.pastels.length],
        tilt: _tilts[n % _tilts.length],
      ),
    );
  }
}
