import 'package:flutter/material.dart';

/// Rebuilds only its own subtree when the pointer enters or leaves.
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

  @override
  State<Hoverable> createState() => _HoverableState();
}

class _HoverableState extends State<Hoverable> {
  bool _hovered = false;

  void _setHovered(bool value) {
    if (_hovered != value) setState(() => _hovered = value);
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: widget.cursor,
      onEnter: (_) => _setHovered(true),
      onExit: (_) => _setHovered(false),
      child: widget.builder(context, _hovered, widget.child),
    );
  }
}
