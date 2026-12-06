import 'package:ahmed_abdelfattah/core/theme/app_colors.dart';
import 'package:ahmed_abdelfattah/models/project_model.dart';
import 'package:ahmed_abdelfattah/utils/url_launcher_helper.dart';
import 'package:ahmed_abdelfattah/views/shared/reveal.dart';
import 'package:ahmed_abdelfattah/views/shared/sticker_card.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

/// One app as a tilted pastel card: cover, name, summary and its links.
class ProjectCard extends StatelessWidget {
  const ProjectCard({
    required this.project,
    required this.color,
    required this.tilt,
    super.key,
  });

  final ProjectModel project;
  final Color color;
  final double tilt;

  static const double _coverWidth = 420;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final pixelRatio = MediaQuery.devicePixelRatioOf(context);
    final meta = [
      ?project.kind,
      // "Web app · Web" says the same thing twice.
      if (project.kind == null || project.platforms != 'Web') project.platforms,
    ].where((part) => part.isNotEmpty).join(' · ');

    return StickerCard(
      color: color,
      tilt: tilt,
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: AspectRatio(
              aspectRatio: 16 / 9,
              child: Image.asset(
                project.cover,
                fit: BoxFit.cover,
                cacheWidth: (_coverWidth * pixelRatio).round(),
                semanticLabel: '${project.name} cover',
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            project.name,
            textAlign: TextAlign.center,
            style: theme.textTheme.headlineSmall,
          ),
          if (meta.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              meta,
              textAlign: TextAlign.center,
              style: theme.textTheme.labelSmall,
            ),
          ],
          if (project.metric != null || project.isInDevelopment) ...[
            const SizedBox(height: 10),
            Wrap(
              alignment: WrapAlignment.center,
              spacing: 8,
              runSpacing: 8,
              children: [
                if (project.metric case final metric?)
                  _Badge(label: metric, countUp: true),
                if (project.isInDevelopment)
                  const _Badge(label: 'In development'),
              ],
            ),
          ],
          const SizedBox(height: 10),
          Text(
            project.description,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium,
          ),
          const Spacer(),
          const SizedBox(height: 16),
          _Links(project: project),
          const SizedBox(height: 4),
        ],
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge({required this.label, this.countUp = false});

  final String label;

  /// Counts the leading number up from zero as the badge appears.
  final bool countUp;

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.labelSmall;
    return DecoratedBox(
      decoration: const ShapeDecoration(
        color: AppColors.paper,
        shape: StadiumBorder(side: BorderSide()),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        child: countUp
            ? Reveal(
                delay: const Duration(milliseconds: 250),
                duration: const Duration(milliseconds: 1400),
                child: _CountUp(label, style: style),
              )
            : Text(label, style: style),
      ),
    );
  }
}

/// Text such as "30,000+ active users" whose number counts up while the
/// nearest [Reveal] runs. Keeps the final width throughout, so the badge
/// never resizes.
class _CountUp extends StatelessWidget {
  const _CountUp(this.text, {this.style});

  final String text;
  final TextStyle? style;

  static final RegExp _number = RegExp(r'^(\d[\d,]*)(.*)$');

  /// Groups thousands with commas: 30000 becomes "30,000".
  static String _grouped(int value) => value.toString().replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+(?!\d))'),
    (_) => ',',
  );

  @override
  Widget build(BuildContext context) {
    final match = _number.firstMatch(text);
    if (match == null) return Text(text, style: style);
    final target = int.parse(match[1]!.replaceAll(',', ''));
    final rest = match[2]!;
    final progress = Reveal.animationOf(context);

    return AnimatedBuilder(
      animation: progress,
      builder: (context, _) {
        final finalText = Text(text, style: style);
        if (progress.value == 1) return finalText;
        final count = _grouped((target * progress.value).round());
        return Semantics(
          label: text,
          excludeSemantics: true,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Holds the final width; the counting text sits on top.
              Opacity(opacity: 0, child: finalText),
              Text('$count$rest', style: style, maxLines: 1),
            ],
          ),
        );
      },
    );
  }
}

/// White pills for each place the app can be opened.
class _Links extends StatelessWidget {
  const _Links({required this.project});

  final ProjectModel project;

  @override
  Widget build(BuildContext context) {
    final links = [
      if (project.appStoreUrl case final url?)
        _PillLink(
          label: 'App Store',
          icon: FontAwesomeIcons.apple,
          url: url,
          semanticLabel: 'Open ${project.name} on the App Store',
        ),
      if (project.playStoreUrl case final url?)
        _PillLink(
          label: 'Google Play',
          icon: FontAwesomeIcons.googlePlay,
          url: url,
          semanticLabel: 'Open ${project.name} on Google Play',
        ),
      if (project.webUrl case final url?)
        _PillLink(
          label: project.isInDevelopment ? 'View preview' : 'Visit site',
          icon: FontAwesomeIcons.arrowUpRightFromSquare,
          url: url,
          semanticLabel: 'Open ${project.name} on the web',
        ),
    ];
    if (links.isEmpty) {
      return Text(
        'Private release',
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.labelSmall,
      );
    }
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 8,
      runSpacing: 8,
      children: links,
    );
  }
}

class _PillLink extends StatelessWidget {
  const _PillLink({
    required this.label,
    required this.icon,
    required this.url,
    required this.semanticLabel,
  });

  final String label;
  final FaIconData icon;
  final String url;
  final String semanticLabel;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      link: true,
      label: semanticLabel,
      excludeSemantics: true,
      child: OutlinedButton.icon(
        onPressed: () => UrlLauncherHelper.openUrl(url),
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(0, 40),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          textStyle: Theme.of(context).textTheme.labelMedium,
        ),
        icon: FaIcon(icon, size: 15),
        label: Text(label),
      ),
    );
  }
}
