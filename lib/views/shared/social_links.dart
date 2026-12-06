import 'package:ahmed_abdelfattah/core/constants/app_strings.dart';
import 'package:ahmed_abdelfattah/core/theme/app_colors.dart';
import 'package:ahmed_abdelfattah/utils/url_launcher_helper.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

/// GitHub, LinkedIn and WhatsApp as icon buttons.
class SocialLinks extends StatelessWidget {
  const SocialLinks({this.color = AppColors.ink, this.size = 22, super.key});

  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _SocialButton(
          tooltip: 'GitHub',
          icon: FontAwesomeIcons.github,
          color: color,
          size: size,
          onPressed: () => UrlLauncherHelper.openUrl(AppStrings.githubUrl),
        ),
        _SocialButton(
          tooltip: 'LinkedIn',
          icon: FontAwesomeIcons.linkedinIn,
          color: color,
          size: size,
          onPressed: () => UrlLauncherHelper.openUrl(AppStrings.linkedinUrl),
        ),
        _SocialButton(
          tooltip: 'WhatsApp',
          icon: FontAwesomeIcons.whatsapp,
          color: color,
          size: size,
          onPressed: () => UrlLauncherHelper.openUrl(AppStrings.whatsappUrl),
        ),
      ],
    );
  }
}

class _SocialButton extends StatelessWidget {
  const _SocialButton({
    required this.tooltip,
    required this.icon,
    required this.color,
    required this.size,
    required this.onPressed,
  });

  final String tooltip;
  final FaIconData icon;
  final Color color;
  final double size;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: tooltip,
      onPressed: onPressed,
      color: color,
      icon: FaIcon(icon, size: size),
    );
  }
}
