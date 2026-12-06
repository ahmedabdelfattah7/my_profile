import 'package:ahmed_abdelfattah/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

/// Text on a flat pastel block, like a highlighter stroke.
class HighlightText extends StatelessWidget {
  const HighlightText(
    this.text, {
    this.color = AppColors.butter,
    this.style,
    this.padding = const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
    super.key,
  });

  final String text;
  final Color color;
  final TextStyle? style;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(color: color),
      child: Padding(
        padding: padding,
        child: Text(text, style: style),
      ),
    );
  }
}
