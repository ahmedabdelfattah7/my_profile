import 'package:ahmed_abdelfattah/core/theme/app_colors.dart';
import 'package:ahmed_abdelfattah/models/experience_model.dart';
import 'package:ahmed_abdelfattah/views/shared/sticker_card.dart';
import 'package:flutter/material.dart';

/// One role as a pastel card: initial, dates, role, then what was done.
class ExperienceTile extends StatelessWidget {
  const ExperienceTile({
    required this.experience,
    required this.color,
    super.key,
  });

  final ExperienceModel experience;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final meta = [?experience.period, ?experience.location].join(' · ');

    return StickerCard(
      color: color,
      showCorner: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            // Clear of the corner circle.
            padding: const EdgeInsetsDirectional.only(end: 28),
            child: Row(
              children: [
                _Initial(company: experience.company),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (meta.isNotEmpty)
                        Text(meta, style: theme.textTheme.labelSmall),
                      const SizedBox(height: 2),
                      Text(
                        '${experience.role} at ${experience.company}',
                        style: theme.textTheme.titleLarge,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const Divider(),
          const SizedBox(height: 16),
          for (final highlight in experience.highlights)
            _Highlight(text: highlight),
        ],
      ),
    );
  }
}

/// The company's first letter on a white tile, in place of a logo.
class _Initial extends StatelessWidget {
  const _Initial({required this.company});

  final String company;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: Container(
        width: 44,
        height: 44,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: AppColors.paper,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(),
        ),
        child: Text(
          company.characters.first,
          style: Theme.of(context).textTheme.titleLarge,
        ),
      ),
    );
  }
}

class _Highlight extends StatelessWidget {
  const _Highlight({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.bodyMedium;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 10),
            child: Container(
              width: 5,
              height: 5,
              decoration: const BoxDecoration(
                color: AppColors.ink,
                shape: BoxShape.circle,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(child: Text(text, style: style)),
        ],
      ),
    );
  }
}
