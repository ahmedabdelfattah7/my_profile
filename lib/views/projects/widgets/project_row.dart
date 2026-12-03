import 'package:ahmed_abdelfattah/models/project_model.dart';
import 'package:ahmed_abdelfattah/utils/url_launcher_helper.dart';
import 'package:ahmed_abdelfattah/views/shared/store_badge_button.dart';
import 'package:ahmed_abdelfattah/views/shared/tag_chip.dart';
import 'package:flutter/material.dart';

/// One app inside a [ProjectGroup] panel.
class ProjectRow extends StatelessWidget {
  const ProjectRow({
    required this.project,
    required this.showDivider,
    super.key,
  });

  final ProjectModel project;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return DecoratedBox(
      decoration: BoxDecoration(
        border: showDivider
            ? Border(
                bottom: BorderSide(color: theme.colorScheme.outlineVariant),
              )
            : null,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 12,
              runSpacing: 4,
              crossAxisAlignment: WrapCrossAlignment.end,
              children: [
                Text(project.name, style: theme.textTheme.titleLarge),
                if (project.kind != null || project.platforms.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 3),
                    child: Text(
                      project.kind ?? project.platforms,
                      style: theme.textTheme.labelSmall,
                    ),
                  ),
                if (project.isInDevelopment)
                  const Padding(
                    padding: EdgeInsets.only(bottom: 2),
                    child: _InDevelopmentLabel(),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 600),
              child: Text(
                project.description,
                style: theme.textTheme.bodyMedium,
              ),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final tech in project.technologies) TagChip(label: tech),
              ],
            ),
            if (project.hasLinks) ...[
              const SizedBox(height: 20),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  if (project.appStoreUrl case final url?)
                    StoreBadgeButton(
                      storeType: StoreType.appStore,
                      url: url,
                      appName: project.name,
                    ),
                  if (project.playStoreUrl case final url?)
                    StoreBadgeButton(
                      storeType: StoreType.playStore,
                      url: url,
                      appName: project.name,
                    ),
                  if (project.webUrl case final url?)
                    OutlinedButton.icon(
                      onPressed: () => UrlLauncherHelper.openUrl(url),
                      icon: const Icon(Icons.open_in_new_rounded, size: 16),
                      label: Text(
                        project.isInDevelopment ? 'View preview' : 'Visit site',
                      ),
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(0, 40),
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                      ),
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Quiet status for an app that is still being built.
class _InDevelopmentLabel extends StatelessWidget {
  const _InDevelopmentLabel();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border.all(color: theme.colorScheme.outlineVariant),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            DecoratedBox(
              decoration: BoxDecoration(
                color: theme.colorScheme.primary,
                shape: BoxShape.circle,
              ),
              child: const SizedBox.square(dimension: 6),
            ),
            const SizedBox(width: 6),
            Text(
              'In development',
              style: theme.textTheme.labelSmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
