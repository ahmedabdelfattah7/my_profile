import 'package:ahmed_abdelfattah/core/theme/app_colors.dart';
import 'package:ahmed_abdelfattah/core/theme/app_motion.dart';
import 'package:ahmed_abdelfattah/data/portfolio_data.dart';
import 'package:ahmed_abdelfattah/models/skill_model.dart';
import 'package:ahmed_abdelfattah/views/shared/doodles.dart';
import 'package:ahmed_abdelfattah/views/shared/reveal.dart';
import 'package:ahmed_abdelfattah/views/shared/section_container.dart';
import 'package:ahmed_abdelfattah/views/shared/sticker_card.dart';
import 'package:flutter/material.dart';

/// Skill groups as pastel tiles. Each opens on hover or tap to list its
/// skills.
class ServicesSection extends StatelessWidget {
  const ServicesSection({super.key});

  static const List<Color> _colors = [
    AppColors.pink,
    AppColors.butter,
    AppColors.sky,
    AppColors.lime,
  ];
  static const double _gap = 16;

  @override
  Widget build(BuildContext context) {
    const groups = PortfolioData.skills;
    return SectionContainer(
      title: 'What I work with',
      highlight: AppColors.pink,
      curl: ArrowCurl.left,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final perRow = constraints.maxWidth >= 680 ? 2 : 1;
          final tileWidth =
              (constraints.maxWidth - _gap * (perRow - 1)) / perRow;
          return Wrap(
            spacing: _gap,
            runSpacing: _gap,
            children: [
              for (final (i, group) in groups.indexed)
                SizedBox(
                  width: tileWidth,
                  child: Reveal(
                    delay: AppMotion.stagger * (i % perRow),
                    child: _ServiceTile(
                      group: group,
                      // In two columns each row starts one colour later,
                      // so neighbours never share a colour; one column
                      // simply cycles through them all.
                      color:
                          _colors[(perRow == 1 ? i : i ~/ perRow + i) %
                              _colors.length],
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _ServiceTile extends StatefulWidget {
  const _ServiceTile({required this.group, required this.color});

  final SkillGroup group;
  final Color color;

  @override
  State<_ServiceTile> createState() => _ServiceTileState();
}

class _ServiceTileState extends State<_ServiceTile> {
  bool _hovered = false;
  bool _focused = false;
  bool _pinned = false;

  bool get _open => _hovered || _pinned;

  /// Click, tap, Enter or Space. Always flips what is shown: an open tile
  /// closes even while the mouse is over it, a closed one opens and stays.
  void _toggle() => setState(() {
    _pinned = !_open;
    _hovered = false;
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return FocusableActionDetector(
      mouseCursor: SystemMouseCursors.click,
      onShowHoverHighlight: (value) => setState(() => _hovered = value),
      onShowFocusHighlight: (value) => setState(() => _focused = value),
      actions: {
        ActivateIntent: CallbackAction<ActivateIntent>(
          onInvoke: (_) {
            _toggle();
            return null;
          },
        ),
      },
      child: Semantics(
        button: true,
        expanded: _open,
        child: GestureDetector(
          onTap: _toggle,
          behavior: HitTestBehavior.opaque,
          child: StickerCard(
            color: widget.color,
            showCorner: true,
            cornerFilled: _open,
            raised: _focused,
            padding: const EdgeInsets.fromLTRB(28, 32, 28, 32),
            child: SizedBox(
              width: double.infinity,
              child: Column(
                children: [
                  Text(
                    widget.group.name,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.titleLarge,
                  ),
                  AnimatedSize(
                    duration: AppMotion.fast * 2,
                    curve: AppMotion.ease,
                    alignment: Alignment.topCenter,
                    child: _open
                        ? Padding(
                            padding: const EdgeInsets.only(top: 12),
                            child: Text(
                              widget.group.skills.join(' · '),
                              textAlign: TextAlign.center,
                              style: theme.textTheme.bodyMedium,
                            ),
                          )
                        : const SizedBox(width: double.infinity),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
