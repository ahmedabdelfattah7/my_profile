import 'package:ahmed_abdelfattah/core/constants/app_strings.dart';
import 'package:ahmed_abdelfattah/utils/url_launcher_helper.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

/// GitHub, LinkedIn and email as compact icon buttons.
class SocialLinks extends StatelessWidget {
  const SocialLinks({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _SocialButton(
          tooltip: 'GitHub',
          icon: FontAwesomeIcons.github,
          onPressed: _openGitHub,
        ),
        _SocialButton(
          tooltip: 'LinkedIn',
          icon: FontAwesomeIcons.linkedinIn,
          onPressed: _openLinkedIn,
        ),
        _SocialButton(
          tooltip: 'Email',
          icon: FontAwesomeIcons.envelope,
          onPressed: _openEmail,
        ),
      ],
    );
  }

  static void _openGitHub() => UrlLauncherHelper.openUrl(AppStrings.githubUrl);
  static void _openLinkedIn() =>
      UrlLauncherHelper.openUrl(AppStrings.linkedinUrl);
  static void _openEmail() => UrlLauncherHelper.openEmail(AppStrings.email);
}

class _SocialButton extends StatelessWidget {
  const _SocialButton({
    required this.tooltip,
    required this.icon,
    required this.onPressed,
  });

  final String tooltip;
  final FaIconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: tooltip,
      onPressed: onPressed,
      icon: FaIcon(icon, size: 18),
    );
  }
}
