import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// One contact row. Tapping opens the value when [onOpen] is set; the copy
/// button copies it.
class ContactItem extends StatelessWidget {
  const ContactItem({
    required this.icon,
    required this.label,
    required this.value,
    this.onOpen,
    this.copyable = false,
    super.key,
  });

  final IconData icon;
  final String label;
  final String value;
  final VoidCallback? onOpen;
  final bool copyable;

  Future<void> _copy(BuildContext context) async {
    final messenger = ScaffoldMessenger.of(context);
    await Clipboard.setData(ClipboardData(text: value));
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('$label copied'),
          duration: const Duration(seconds: 2),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return InkWell(
      onTap: onOpen,
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(20, 12, 8, 12),
        child: Row(
          children: [
            Icon(icon, size: 20, color: colors.outline),
            const SizedBox(width: 24),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: theme.textTheme.bodySmall),
                  const SizedBox(height: 2),
                  Text(
                    // Lets long emails wrap after the @ on narrow screens.
                    value.replaceFirst('@', '@​'),
                    style: theme.textTheme.titleMedium,
                  ),
                ],
              ),
            ),
            if (copyable)
              IconButton(
                tooltip: 'Copy ${label.toLowerCase()}',
                onPressed: () => _copy(context),
                icon: const Icon(Icons.copy_rounded, size: 18),
              )
            else
              const SizedBox(width: 48),
          ],
        ),
      ),
    );
  }
}
