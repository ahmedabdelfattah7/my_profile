import 'package:ahmed_abdelfattah/core/theme/app_motion.dart';
import 'package:ahmed_abdelfattah/models/portfolio_section.dart';
import 'package:ahmed_abdelfattah/views/shared/hoverable.dart';
import 'package:flutter/material.dart';

/// One node of the navigation's widget tree: a guide line, the section's
/// label and its number. The active node is selected like in DevTools.
class NavItem extends StatelessWidget {
  const NavItem({
    required this.section,
    required this.isActive,
    required this.isLast,
    required this.onTap,
    super.key,
  });

  final PortfolioSection section;
  final bool isActive;

  /// The last child ends its guide line with a corner.
  final bool isLast;
  final VoidCallback onTap;

  static const double height = 36;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Semantics(
      selected: isActive,
      button: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        hoverColor: Colors.transparent,
        child: Hoverable(
          builder: (context, hovered, _) => SizedBox(
            height: height,
            child: Row(
              children: [
                CustomPaint(
                  size: const Size(24, height),
                  painter: _TreeGuidePainter(
                    color: colors.outlineVariant,
                    isLast: isLast,
                  ),
                ),
                Expanded(
                  child: AnimatedContainer(
                    duration: AppMotion.fast,
                    curve: AppMotion.ease,
                    height: 32,
                    padding: const EdgeInsetsDirectional.only(
                      start: 10,
                      end: 10,
                    ),
                    decoration: BoxDecoration(
                      color: isActive
                          ? colors.surfaceContainerHighest
                          : hovered
                          ? colors.surfaceContainerHighest.withValues(
                              alpha: 0.5,
                            )
                          : colors.surfaceContainerHighest.withValues(
                              alpha: 0,
                            ),
                      borderRadius: BorderRadius.circular(8),
                      border: BorderDirectional(
                        start: BorderSide(
                          color: isActive
                              ? colors.primary
                              : colors.primary.withValues(alpha: 0),
                          width: 2,
                        ),
                      ),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            section.label,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.labelLarge?.copyWith(
                              color: isActive || hovered
                                  ? colors.onSurface
                                  : colors.onSurfaceVariant,
                            ),
                          ),
                        ),
                        Text(
                          section.number,
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: isActive ? colors.secondary : colors.outline,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Draws `├─` or `└─` as hairlines, so the guides join across rows.
class _TreeGuidePainter extends CustomPainter {
  const _TreeGuidePainter({required this.color, required this.isLast});

  final Color color;
  final bool isLast;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1;
    const x = 8.5;
    final midY = size.height / 2;
    canvas
      ..drawLine(
        const Offset(x, 0),
        Offset(x, isLast ? midY : size.height),
        paint,
      )
      ..drawLine(Offset(x, midY), Offset(size.width - 2, midY), paint);
  }

  @override
  bool shouldRepaint(_TreeGuidePainter oldDelegate) =>
      color != oldDelegate.color || isLast != oldDelegate.isLast;
}
