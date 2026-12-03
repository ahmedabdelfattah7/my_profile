import 'package:ahmed_abdelfattah/core/constants/app_strings.dart';
import 'package:ahmed_abdelfattah/views/shared/theme_toggle_button.dart';
import 'package:flutter/material.dart';

/// Top bar for phones and tablets: name, theme toggle and the menu.
class CompactHeader extends StatelessWidget {
  const CompactHeader({
    required this.onMenuPressed,
    required this.onNamePressed,
    super.key,
  });

  final VoidCallback onMenuPressed;
  final VoidCallback onNamePressed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: theme.scaffoldBackgroundColor,
        border: Border(
          bottom: BorderSide(color: theme.colorScheme.outlineVariant),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: SizedBox(
          height: 56,
          child: Padding(
            padding: const EdgeInsetsDirectional.only(start: 12, end: 4),
            child: Row(
              children: [
                Expanded(
                  child: Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: TextButton(
                      onPressed: onNamePressed,
                      child: Text(
                        AppStrings.name,
                        style: theme.textTheme.titleMedium,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                ),
                const ThemeToggleButton(),
                IconButton(
                  tooltip: 'Open navigation',
                  onPressed: onMenuPressed,
                  icon: const Icon(Icons.menu_rounded, size: 22),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
