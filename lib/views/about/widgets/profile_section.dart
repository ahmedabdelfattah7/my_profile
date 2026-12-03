import 'package:ahmed_abdelfattah/core/constants/app_assets.dart';
import 'package:ahmed_abdelfattah/core/constants/app_strings.dart';
import 'package:ahmed_abdelfattah/data/portfolio_data.dart';
import 'package:ahmed_abdelfattah/views/experience/widgets/experience_tile.dart';
import 'package:flutter/material.dart';

/// Portrait, education and volunteering.
class ProfileSection extends StatelessWidget {
  const ProfileSection({super.key});

  static const double _maxPhotoWidth = 320;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final pixelRatio = MediaQuery.devicePixelRatioOf(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: _maxPhotoWidth),
          child: AspectRatio(
            aspectRatio: 4 / 5,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: ColoredBox(
                // The portrait is a transparent cutout; give it a tile.
                color: theme.colorScheme.surfaceContainerHighest,
                child: Image.asset(
                  AppAssets.profileImage,
                  fit: BoxFit.cover,
                  alignment: Alignment.bottomCenter,
                  cacheWidth: (_maxPhotoWidth * pixelRatio).round(),
                  semanticLabel: 'Portrait of ${AppStrings.name}',
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 40),
        const _Label('Education'),
        const SizedBox(height: 12),
        Text(PortfolioData.educationDegree, style: theme.textTheme.titleMedium),
        const SizedBox(height: 4),
        Text(PortfolioData.educationSchool, style: theme.textTheme.bodySmall),
        const SizedBox(height: 40),
        const _Label('Volunteering & leadership'),
        const SizedBox(height: 12),
        const ExperienceDetails(experience: PortfolioData.volunteering),
      ],
    );
  }
}

class _Label extends StatelessWidget {
  const _Label(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(text, style: Theme.of(context).textTheme.labelSmall);
  }
}
