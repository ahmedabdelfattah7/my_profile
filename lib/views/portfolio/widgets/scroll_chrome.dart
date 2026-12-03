import 'package:ahmed_abdelfattah/core/theme/app_motion.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/// A 2px bar showing how far the page has been read. Only this widget
/// rebuilds on scroll.
class ScrollProgressBar extends StatelessWidget {
  const ScrollProgressBar({required this.controller, super.key});

  final ScrollController controller;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.primary;
    return IgnorePointer(
      child: ListenableBuilder(
        listenable: controller,
        builder: (context, _) {
          var progress = 0.0;
          if (controller.hasClients) {
            final position = controller.position;
            if (position.hasContentDimensions && position.maxScrollExtent > 0) {
              progress = (position.pixels / position.maxScrollExtent).clamp(
                0,
                1,
              );
            }
          }
          return Align(
            alignment: AlignmentDirectional.centerStart,
            child: FractionallySizedBox(
              widthFactor: progress,
              child: SizedBox(height: 2, child: ColoredBox(color: color)),
            ),
          );
        },
      ),
    );
  }
}

/// Appears once the hero is scrolled away.
class BackToTopButton extends StatelessWidget {
  const BackToTopButton({
    required this.visible,
    required this.onPressed,
    super.key,
  });

  final ValueListenable<bool> visible;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final button = Material(
      color: colors.surface,
      shape: CircleBorder(side: BorderSide(color: colors.outlineVariant)),
      elevation: 0,
      child: IconButton(
        tooltip: 'Back to top',
        onPressed: onPressed,
        icon: const Icon(Icons.arrow_upward_rounded, size: 20),
      ),
    );

    return ValueListenableBuilder<bool>(
      valueListenable: visible,
      child: button,
      builder: (context, isVisible, child) => IgnorePointer(
        ignoring: !isVisible,
        child: AnimatedOpacity(
          opacity: isVisible ? 1 : 0,
          duration: AppMotion.fast,
          curve: AppMotion.ease,
          child: AnimatedSlide(
            offset: isVisible ? Offset.zero : const Offset(0, 0.25),
            duration: AppMotion.fast,
            curve: AppMotion.ease,
            child: ExcludeSemantics(excluding: !isVisible, child: child),
          ),
        ),
      ),
    );
  }
}
