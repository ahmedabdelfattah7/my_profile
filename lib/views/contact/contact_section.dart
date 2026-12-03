import 'package:ahmed_abdelfattah/core/constants/app_strings.dart';
import 'package:ahmed_abdelfattah/models/portfolio_section.dart';
import 'package:ahmed_abdelfattah/utils/url_launcher_helper.dart';
import 'package:ahmed_abdelfattah/views/contact/widgets/contact_item.dart';
import 'package:ahmed_abdelfattah/views/shared/reveal.dart';
import 'package:ahmed_abdelfattah/views/shared/section_container.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return SectionContainer(
      section: PortfolioSection.contact,
      title: "Let's work together",
      subtitle: AppStrings.availability,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Reveal(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 640),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: colors.surface,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: colors.outlineVariant),
                ),
                child: const Padding(
                  padding: EdgeInsets.symmetric(vertical: 8),
                  child: Column(
                    children: [
                      ContactItem(
                        icon: Icons.mail_outline_rounded,
                        label: 'Email',
                        value: AppStrings.email,
                        onOpen: _openEmail,
                        copyable: true,
                      ),
                      _InsetDivider(),
                      ContactItem(
                        icon: Icons.phone_outlined,
                        label: 'Phone',
                        value: AppStrings.phone,
                        onOpen: _openPhone,
                        copyable: true,
                      ),
                      _InsetDivider(),
                      ContactItem(
                        icon: Icons.location_on_outlined,
                        label: 'Based in',
                        value: AppStrings.location,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          Reveal(
            delay: const Duration(milliseconds: 60),
            child: Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                OutlinedButton.icon(
                  onPressed: () =>
                      UrlLauncherHelper.openUrl(AppStrings.githubUrl),
                  icon: const FaIcon(FontAwesomeIcons.github, size: 16),
                  label: const Text('GitHub'),
                ),
                OutlinedButton.icon(
                  onPressed: () =>
                      UrlLauncherHelper.openUrl(AppStrings.linkedinUrl),
                  icon: const FaIcon(FontAwesomeIcons.linkedinIn, size: 16),
                  label: const Text('LinkedIn'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 96),
          const _Footer(),
          // Keeps the last line clear of the floating back-to-top button.
          const SizedBox(height: 48),
        ],
      ),
    );
  }

  static void _openEmail() => UrlLauncherHelper.openEmail(AppStrings.email);
  static void _openPhone() => UrlLauncherHelper.openPhone(AppStrings.phone);
}

class _InsetDivider extends StatelessWidget {
  const _InsetDivider();

  @override
  Widget build(BuildContext context) {
    return const Divider(indent: 64, endIndent: 20);
  }
}

class _Footer extends StatelessWidget {
  const _Footer();

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.bodySmall;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Divider(),
        const SizedBox(height: 20),
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          spacing: 16,
          runSpacing: 8,
          children: [
            Text('© ${DateTime.now().year} ${AppStrings.name}', style: style),
            Text('Built with Flutter', style: style),
          ],
        ),
      ],
    );
  }
}
