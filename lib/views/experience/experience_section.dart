import 'package:ahmed_abdelfattah/core/theme/app_colors.dart';
import 'package:ahmed_abdelfattah/data/portfolio_data.dart';
import 'package:ahmed_abdelfattah/views/experience/widgets/experience_tile.dart';
import 'package:ahmed_abdelfattah/views/shared/doodles.dart';
import 'package:ahmed_abdelfattah/views/shared/reveal.dart';
import 'package:ahmed_abdelfattah/views/shared/section_container.dart';
import 'package:flutter/material.dart';

/// Roles as a centred stack of pastel cards, with sparkles in the margins
/// on wide screens.
class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  static const double _columnWidth = 680;
  static const List<Color> _colors = [
    AppColors.lime,
    AppColors.butter,
    AppColors.pink,
    AppColors.sky,
  ];

  @override
  Widget build(BuildContext context) {
    const entries = PortfolioData.experience;
    final column = Column(
      children: [
        for (final (i, entry) in entries.indexed) ...[
          if (i > 0) const SizedBox(height: 20),
          Reveal(
            child: ExperienceTile(
              experience: entry,
              color: _colors[i % _colors.length],
            ),
          ),
        ],
      ],
    );

    return SectionContainer(
      title: 'My Experience',
      highlight: AppColors.sky,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final centred = Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: _columnWidth),
              child: column,
            ),
          );
          final margin = (constraints.maxWidth - _columnWidth) / 2;
          if (margin < 80) return centred;
          return Stack(
            clipBehavior: Clip.none,
            children: [
              centred,
              PositionedDirectional(
                start: margin - 70,
                top: 120,
                child: const Reveal(
                  delay: Duration(milliseconds: 200),
                  child: Sparkle(color: AppColors.sky, size: 40),
                ),
              ),
              PositionedDirectional(
                end: margin - 76,
                top: 360,
                child: const Reveal(
                  delay: Duration(milliseconds: 200),
                  child: Sparkle(color: AppColors.pink, size: 48),
                ),
              ),
              PositionedDirectional(
                start: margin - 60,
                top: 720,
                child: const Reveal(
                  delay: Duration(milliseconds: 200),
                  child: Sparkle(color: AppColors.butter, size: 34),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
