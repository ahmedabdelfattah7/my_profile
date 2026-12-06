import 'dart:async';
import 'dart:math' as math;

import 'package:ahmed_abdelfattah/core/theme/app_motion.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

/// Fades and lifts [child] in once, the first time it scrolls into view.
/// Shows it immediately when the platform asks for reduced motion.
///
/// Descendants can run their own entrance in step with it through
/// [animationOf], such as a line that draws itself or a number that counts.
class Reveal extends StatefulWidget {
  const Reveal({
    required this.child,
    this.delay = Duration.zero,
    this.duration = AppMotion.enter,
    super.key,
  });

  final Widget child;
  final Duration delay;
  final Duration duration;

  /// The entrance progress (0 to 1, eased) of the nearest [Reveal], or a
  /// completed animation outside one.
  static Animation<double> animationOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<_RevealScope>()?.progress ??
      kAlwaysCompleteAnimation;

  @override
  State<Reveal> createState() => _RevealState();
}

class _RevealState extends State<Reveal> with SingleTickerProviderStateMixin {
  static const double _rise = 12;

  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: widget.duration,
  );
  late final Animation<double> _progress = CurvedAnimation(
    parent: _controller,
    curve: AppMotion.ease,
  );
  ScrollPosition? _position;
  Timer? _delayTimer;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_controller.value > 0 || _delayTimer != null) return;
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.value = 1;
      _detach();
      return;
    }
    final position = Scrollable.maybeOf(context)?.position;
    if (position != _position) {
      _detach();
      _position = position?..addListener(_checkVisibility);
    }
    WidgetsBinding.instance.addPostFrameCallback((_) => _checkVisibility());
  }

  void _checkVisibility() {
    if (!mounted || _delayTimer != null || _controller.value > 0) return;
    final box = context.findRenderObject();
    final position = _position;
    if (box is! RenderBox || !box.attached || !box.hasSize) return;
    if (position == null || !position.hasViewportDimension) {
      _start();
      return;
    }
    final top = RenderAbstractViewport.of(box).getOffsetToReveal(box, 0).offset;
    if (position.pixels + position.viewportDimension * 0.92 >= top) _start();
  }

  void _start() {
    _detach();
    _delayTimer = Timer(widget.delay, () {
      if (mounted) _controller.forward();
    });
  }

  void _detach() {
    _position?.removeListener(_checkVisibility);
    _position = null;
  }

  @override
  void dispose() {
    _detach();
    _delayTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _progress,
      child: AnimatedBuilder(
        animation: _progress,
        builder: (context, child) => Transform.translate(
          offset: Offset(0, _rise * (1 - _progress.value)),
          child: child,
        ),
        child: _RevealScope(progress: _progress, child: widget.child),
      ),
    );
  }
}

class _RevealScope extends InheritedWidget {
  const _RevealScope({required this.progress, required super.child});

  final Animation<double> progress;

  @override
  bool updateShouldNotify(_RevealScope oldWidget) =>
      progress != oldWidget.progress;
}

/// Swings and scales [child] into place while the nearest [Reveal] runs,
/// like a sticker being pressed down. Outside a [Reveal] it does nothing.
class SettleIn extends StatelessWidget {
  const SettleIn({required this.child, this.turn = 0, super.key});

  final Widget child;

  /// Extra rotation in degrees at the start, settling to none.
  final double turn;

  static const double _startScale = 0.94;

  @override
  Widget build(BuildContext context) {
    final progress = Reveal.animationOf(context);
    return AnimatedBuilder(
      animation: progress,
      child: child,
      builder: (context, child) {
        final t = progress.value;
        if (t == 1) return child!;
        return Transform.rotate(
          angle: turn * (1 - t) * math.pi / 180,
          child: Transform.scale(
            scale: _startScale + (1 - _startScale) * t,
            child: child,
          ),
        );
      },
    );
  }
}
