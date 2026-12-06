import 'dart:async';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

/// Rebuilds only its own subtree when the pointer enters or leaves.
///
/// Touch screens have no hover, so a press counts too: the effect shows
/// while a finger rests on the widget and lingers briefly after it lifts.
/// A press that turns into a scroll drops it at once.
class Hoverable extends StatefulWidget {
  const Hoverable({
    required this.builder,
    this.child,
    this.cursor = MouseCursor.defer,
    super.key,
  });

  final Widget Function(BuildContext context, bool hovered, Widget? child)
  builder;
  final Widget? child;
  final MouseCursor cursor;

  /// How long the effect stays after a finger lifts, so a quick tap is seen.
  static const Duration touchLinger = Duration(milliseconds: 700);

  @override
  State<Hoverable> createState() => _HoverableState();
}

class _HoverableState extends State<Hoverable> {
  bool _mouseOver = false;
  bool _pressed = false;

  /// Where the current touch went down; null once it ended or scrolled.
  Offset? _pressStart;
  Timer? _release;

  void _update(VoidCallback change) {
    final before = _mouseOver || _pressed;
    change();
    if ((_mouseOver || _pressed) != before) setState(() {});
  }

  void _onPointerDown(PointerDownEvent event) {
    if (event.kind == PointerDeviceKind.mouse) return;
    _release?.cancel();
    _pressStart = event.position;
    _update(() => _pressed = true);
  }

  void _onPointerMove(PointerMoveEvent event) {
    final start = _pressStart;
    if (start == null) return;
    if ((event.position - start).distance > kTouchSlop) _endPress();
  }

  void _onPointerUp(PointerUpEvent event) {
    if (_pressStart == null) return;
    _pressStart = null;
    _release = Timer(Hoverable.touchLinger, _endPress);
  }

  void _endPress() {
    _release?.cancel();
    _pressStart = null;
    if (mounted) _update(() => _pressed = false);
  }

  @override
  void dispose() {
    _release?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // A Listener only observes, so taps and scrolls still reach the
    // buttons and lists inside and around it.
    return Listener(
      onPointerDown: _onPointerDown,
      onPointerMove: _onPointerMove,
      onPointerUp: _onPointerUp,
      onPointerCancel: (_) => _endPress(),
      child: MouseRegion(
        cursor: widget.cursor,
        onEnter: (_) => _update(() => _mouseOver = true),
        onExit: (_) => _update(() => _mouseOver = false),
        child: widget.builder(context, _mouseOver || _pressed, widget.child),
      ),
    );
  }
}
