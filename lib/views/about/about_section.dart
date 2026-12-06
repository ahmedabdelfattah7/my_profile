import 'package:ahmed_abdelfattah/core/constants/app_assets.dart';
import 'package:ahmed_abdelfattah/core/constants/app_strings.dart';
import 'package:ahmed_abdelfattah/core/theme/app_colors.dart';
import 'package:ahmed_abdelfattah/data/portfolio_data.dart';
import 'package:ahmed_abdelfattah/models/portfolio_section.dart';
import 'package:ahmed_abdelfattah/views/shared/reveal.dart';
import 'package:ahmed_abdelfattah/views/shared/section_container.dart';
import 'package:ahmed_abdelfattah/views/shared/sticker_card.dart';
import 'package:flutter/material.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({required this.onNavigate, super.key});

  final ValueChanged<PortfolioSection> onNavigate;

  static const double _twoColumnMinWidth = 880;

  @override
  Widget build(BuildContext context) {
    final text = _AboutText(
      onContact: () => onNavigate(PortfolioSection.contact),
    );
    return SectionContainer(
      title: 'About Me',
      highlight: AppColors.lime,
      child: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth >= _twoColumnMinWidth) {
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(
                  width: 420,
                  child: Reveal(duration: _fanDuration, child: _PhotoStack()),
                ),
                const SizedBox(width: 64),
                Expanded(
                  child: Reveal(
                    delay: const Duration(milliseconds: 100),
                    child: text,
                  ),
                ),
              ],
            );
          }
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Center(
                child: SizedBox(
                  width: 360,
                  child: Reveal(duration: _fanDuration, child: _PhotoStack()),
                ),
              ),
              const SizedBox(height: 48),
              Reveal(child: text),
            ],
          );
        },
      ),
    );
  }
}

/// The photo on top of two fanned, tilted frames.
/// Long enough for the frames to visibly fan out.
const Duration _fanDuration = Duration(milliseconds: 900);

/// The photo on three coloured frames that fan out from behind it as the
/// stack appears.
class _PhotoStack extends StatelessWidget {
  const _PhotoStack();

  static const Curve _fan = Interval(0.15, 1, curve: Curves.easeOutBack);

  @override
  Widget build(BuildContext context) {
    final progress = Reveal.animationOf(context);
    final photo = DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.pink,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(width: 1.5),
      ),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.asset(
            AppAssets.aboutPhoto,
            fit: BoxFit.cover,
            semanticLabel: 'Photo of ${AppStrings.name}',
          ),
        ),
      ),
    );

    return Padding(
      padding: const EdgeInsets.all(28),
      child: AspectRatio(
        aspectRatio: 4 / 5,
        child: AnimatedBuilder(
          animation: progress,
          child: photo,
          builder: (context, photo) {
            final fan = _fan.transform(progress.value);
            return Stack(
              fit: StackFit.expand,
              children: [
                _frame(AppColors.sky, -8 * fan),
                _frame(AppColors.butter, 7 * fan),
                Transform.rotate(angle: degrees(-2 * fan), child: photo),
              ],
            );
          },
        ),
      ),
    );
  }

  static Widget _frame(Color color, double tilt) => Transform.rotate(
    angle: degrees(tilt),
    child: DecoratedBox(
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(width: 1.5),
      ),
    ),
  );
}

class _AboutText extends StatelessWidget {
  const _AboutText({required this.onContact});

  final VoidCallback onContact;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final body = theme.textTheme.bodyLarge?.copyWith(fontSize: 18);
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 620),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(AppStrings.summary, style: body),
          const SizedBox(height: 28),
          const _Fact(
            label: 'Education',
            title: PortfolioData.educationDegree,
            detail: PortfolioData.educationSchool,
          ),
          const SizedBox(height: 20),
          for (final (index, role) in PortfolioData.volunteering.indexed) ...[
            _Fact(
              label: index == 0 ? 'Volunteering' : null,
              title: '${role.role} at ${role.company} · ${role.period}',
              detail: role.highlights.first,
            ),
            const SizedBox(height: 20),
          ],
          _Fact(
            label: 'How I work',
            title: PortfolioData.softSkills.join(' · '),
          ),
          const SizedBox(height: 32),
          OutlinedButton(onPressed: onContact, child: const Text('Contact Me')),
        ],
      ),
    );
  }
}

class _Fact extends StatelessWidget {
  const _Fact({required this.title, this.label, this.detail});

  /// Shown above the title; omitted for later entries of the same group.
  final String? label;
  final String title;
  final String? detail;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label case final label?) ...[
          Text(label, style: theme.textTheme.labelSmall),
          const SizedBox(height: 4),
        ],
        Text(title, style: theme.textTheme.titleLarge),
        if (detail case final detail?) ...[
          const SizedBox(height: 4),
          Text(detail, style: theme.textTheme.bodyMedium),
        ],
      ],
    );
  }
}
