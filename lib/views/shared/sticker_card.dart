import 'dart:math' as math;

import 'package:ahmed_abdelfattah/core/theme/app_colors.dart';
import 'package:ahmed_abdelfattah/core/theme/app_motion.dart';
import 'package:ahmed_abdelfattah/views/shared/hoverable.dart';
import 'package:ahmed_abdelfattah/views/shared/reveal.dart';
import 'package:flutter/material.dart';

/// A pastel card with a black outline, optionally tilted like a sticker.
/// On hover it straightens and casts a hard shadow. Inside a [Reveal] it
/// swings into place as it appears.
class StickerCard extends StatelessWidget {
  const StickerCard({
    required this.child,
    this.color = AppColors.paper,
    this.tilt = 0,
    this.padding = const EdgeInsets.all(20),
    this.showCorner = false,
    this.cornerFilled = false,
    this.raised = false,
    super.key,
  });

  final Widget child;
  final Color color;

  /// Resting rotation in degrees.
  final double tilt;
  final EdgeInsetsGeometry padding;

  /// Shows the small circle in the top-end corner.
  final bool showCorner;

  /// Fills the corner circle, for example while a tile is open.
  final bool cornerFilled;

  /// Casts the hover shadow without a mouse, for example while focused.
  final bool raised;

  static const double radius = 16;

  @override
  Widget build(BuildContext context) {
    final card = Padding(padding: padding, child: child);

    final sticker = Hoverable(
      child: card,
      builder: (context, mouseOver, child) {
        final hovered = mouseOver || raised;
        final decorated = AnimatedContainer(
          duration: AppMotion.fast,
          curve: AppMotion.ease,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(radius),
            border: Border.all(),
            boxShadow: [
              BoxShadow(
                offset: hovered ? const Offset(5, 5) : Offset.zero,
              ),
            ],
          ),
          child: showCorner
              ? Stack(
                  children: [
                    child!,
                    PositionedDirectional(
                      top: 12,
                      end: 12,
                      child: _CornerCircle(filled: cornerFilled),
                    ),
                  ],
                )
              : child,
        );
        if (tilt == 0) return decorated;
        return AnimatedRotation(
          turns: hovered ? 0 : tilt / 360,
          duration: AppMotion.enter,
          curve: AppMotion.ease,
          child: decorated,
        );
      },
    );
    // Tilted cards start tilted the other way and swing to rest.
    return SettleIn(turn: -2 * tilt, child: sticker);
  }
}

class _CornerCircle extends StatelessWidget {
  const _CornerCircle({required this.filled});

  final bool filled;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: AppMotion.fast,
      width: 20,
      height: 20,
      decoration: BoxDecoration(
        color: filled ? AppColors.ink : AppColors.paper,
        shape: BoxShape.circle,
        border: Border.all(),
      ),
    );
  }
}

/// Degrees to radians, for tilting frames that are not [StickerCard]s.
double degrees(double value) => value * math.pi / 180;
