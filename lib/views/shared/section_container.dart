import 'package:ahmed_abdelfattah/core/theme/app_colors.dart';
import 'package:ahmed_abdelfattah/utils/responsive_helper.dart';
import 'package:ahmed_abdelfattah/views/shared/doodles.dart';
import 'package:ahmed_abdelfattah/views/shared/highlight_text.dart';
import 'package:ahmed_abdelfattah/views/shared/reveal.dart';
import 'package:flutter/material.dart';

/// Vertical rhythm and the highlighted title, with its doodled arrow,
/// shared by every content section.
class SectionContainer extends StatelessWidget {
  const SectionContainer({
    required this.title,
    required this.child,
    this.highlight = AppColors.butter,
    this.curl = ArrowCurl.right,
    super.key,
  });

  final String title;
  final Color highlight;
  final ArrowCurl curl;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final titleStyle = theme.textTheme.displaySmall?.copyWith(
      fontSize: context.responsive<double>(compact: 28, expanded: 32),
    );

    return Padding(
      padding: EdgeInsets.symmetric(vertical: context.sectionSpacing / 2),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Reveal(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Semantics(
                  header: true,
                  child: HighlightText(
                    title,
                    color: highlight,
                    style: titleStyle,
                  ),
                ),
                Padding(
                  padding: const EdgeInsetsDirectional.only(start: 32, top: 8),
                  // Its own, slower entrance, so it draws after the title.
                  child: Reveal(
                    delay: const Duration(milliseconds: 200),
                    duration: const Duration(milliseconds: 800),
                    child: DoodleArrow(curl: curl),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          child,
        ],
      ),
    );
  }
}
