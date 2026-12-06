import 'package:ahmed_abdelfattah/core/constants/app_strings.dart';
import 'package:ahmed_abdelfattah/core/theme/app_colors.dart';
import 'package:ahmed_abdelfattah/models/portfolio_section.dart';
import 'package:ahmed_abdelfattah/utils/responsive_helper.dart';
import 'package:ahmed_abdelfattah/utils/url_launcher_helper.dart';
import 'package:ahmed_abdelfattah/views/portfolio/widgets/pill_nav_bar.dart';
import 'package:ahmed_abdelfattah/views/shared/reveal.dart';
import 'package:ahmed_abdelfattah/views/shared/social_links.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// The black footer band: links, the call to action and contact details.
class ContactSection extends StatelessWidget {
  const ContactSection({
    required this.contentWidth,
    required this.onNavigate,
    super.key,
  });

  /// Width of the page's content column, so the footer lines up with it.
  final double contentWidth;
  final ValueChanged<PortfolioSection> onNavigate;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final padding = context.pagePadding;
    final onInk = theme.textTheme.apply(
      bodyColor: AppColors.paper,
      displayColor: AppColors.paper,
    );

    return DecoratedBox(
      decoration: const BoxDecoration(
        color: AppColors.ink,
        borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: contentWidth),
          child: Padding(
            padding: EdgeInsets.fromLTRB(padding, 28, padding, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 16,
                  runSpacing: 8,
                  children: [
                    Wrap(
                      children: [
                        for (final section in PillNavBar.links)
                          TextButton(
                            onPressed: () => onNavigate(section),
                            style: TextButton.styleFrom(
                              foregroundColor: AppColors.paper,
                            ),
                            child: Text(section.label),
                          ),
                      ],
                    ),
                    const SocialLinks(color: AppColors.paper),
                  ],
                ),
                SizedBox(height: context.sectionSpacing / 2),
                Reveal(
                  child: Column(
                    children: [
                      Semantics(
                        header: true,
                        child: Text(
                          'Ready to build your next app?',
                          textAlign: TextAlign.center,
                          style: onInk.displaySmall,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        AppStrings.availability,
                        textAlign: TextAlign.center,
                        style: onInk.bodyLarge?.copyWith(
                          fontSize: 18,
                          color: AppColors.paper.withValues(alpha: 0.75),
                        ),
                      ),
                      const SizedBox(height: 28),
                      FilledButton(
                        onPressed: () =>
                            UrlLauncherHelper.openEmail(AppStrings.email),
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.paper,
                          foregroundColor: AppColors.ink,
                        ),
                        child: const Text('Contact Me'),
                      ),
                      const SizedBox(height: 28),
                      const Wrap(
                        alignment: WrapAlignment.center,
                        spacing: 12,
                        runSpacing: 12,
                        children: [
                          _CopyPill(
                            icon: Icons.mail_outline_rounded,
                            label: 'Email',
                            value: AppStrings.email,
                          ),
                          _CopyPill(
                            icon: Icons.phone_outlined,
                            label: 'Phone',
                            value: AppStrings.phone,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: context.sectionSpacing / 2),
                Divider(color: AppColors.paper.withValues(alpha: 0.2)),
                const SizedBox(height: 16),
                Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  spacing: 16,
                  runSpacing: 8,
                  children: [
                    Text(
                      '© ${DateTime.now().year} ${AppStrings.name}',
                      style: onInk.bodySmall?.copyWith(
                        color: AppColors.paper.withValues(alpha: 0.7),
                      ),
                    ),
                    Text.rich(
                      TextSpan(
                        text: 'Built with Flutter and ',
                        children: [
                          // An icon, not an emoji: it needs no font download
                          // and reads as "love" to screen readers.
                          WidgetSpan(
                            alignment: PlaceholderAlignment.middle,
                            child: Icon(
                              Icons.favorite,
                              size: (onInk.bodySmall?.fontSize ?? 14) + 2,
                              color: AppColors.pink,
                              semanticLabel: 'love',
                            ),
                          ),
                        ],
                      ),
                      style: onInk.bodySmall?.copyWith(
                        color: AppColors.paper.withValues(alpha: 0.7),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// A contact value on an outlined pill; tapping copies it.
class _CopyPill extends StatelessWidget {
  const _CopyPill({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  Future<void> _copy(BuildContext context) async {
    final messenger = ScaffoldMessenger.of(context);
    var message = '$label copied';
    try {
      await Clipboard.setData(ClipboardData(text: value));
    } on PlatformException {
      // The browser can refuse clipboard access.
      message = 'Could not copy the ${label.toLowerCase()}';
    }
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          duration: const Duration(seconds: 2),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: 'Copy ${label.toLowerCase()}',
      child: OutlinedButton.icon(
        onPressed: () => _copy(context),
        style: OutlinedButton.styleFrom(
          backgroundColor: Colors.transparent,
          foregroundColor: AppColors.paper,
          side: BorderSide(color: AppColors.paper.withValues(alpha: 0.5)),
          textStyle: Theme.of(context).textTheme.labelMedium,
        ),
        icon: Icon(icon, size: 18),
        label: Text(
          // Lets long emails wrap after the @ on narrow screens.
          value.replaceFirst('@', '@​'),
        ),
      ),
    );
  }
}
