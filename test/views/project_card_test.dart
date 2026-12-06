import 'package:ahmed_abdelfattah/core/constants/app_assets.dart';
import 'package:ahmed_abdelfattah/core/theme/app_colors.dart';
import 'package:ahmed_abdelfattah/models/project_model.dart';
import 'package:ahmed_abdelfattah/views/projects/widgets/project_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/fake_url_launcher.dart';
import '../helpers/pump_section.dart';

Future<void> _pumpCard(WidgetTester tester, ProjectModel project) =>
    pumpSection(
      tester,
      SizedBox(
        width: 380,
        height: 620,
        child: ProjectCard(project: project, color: AppColors.sky, tilt: 0),
      ),
    );

void main() {
  const storeApp = ProjectModel(
    name: 'Store App',
    description: 'On both stores.',
    cover: AppAssets.kitchCover,
    metric: '1,000+ users',
    appStoreUrl: 'https://apps.apple.com/app/id1',
    playStoreUrl: 'https://play.google.com/store/apps/details?id=a',
  );

  testWidgets('shows its platforms, metric and store links', (tester) async {
    await _pumpCard(tester, storeApp);

    expect(find.text('Store App'), findsOneWidget);
    expect(find.text('iOS · Android'), findsOneWidget);
    expect(find.text('1,000+ users'), findsOneWidget);
    expect(find.text('App Store'), findsOneWidget);
    expect(find.text('Google Play'), findsOneWidget);
    expect(find.text('In development'), findsNothing);
    expect(find.bySemanticsLabel('Store App cover'), findsOneWidget);
  });

  testWidgets('each pill opens its own link', (tester) async {
    final launcher = installFakeUrlLauncher();
    await _pumpCard(tester, storeApp);

    await tester.tap(find.text('App Store'));
    await tester.tap(find.text('Google Play'));
    await tester.pump();

    expect(launcher.launched.map((l) => l.url), [
      storeApp.appStoreUrl,
      storeApp.playStoreUrl,
    ]);
  });

  testWidgets('a web app in development offers a preview', (tester) async {
    await _pumpCard(
      tester,
      const ProjectModel(
        name: 'Dashboard',
        kind: 'Web app',
        description: 'Admin dashboard.',
        cover: AppAssets.kitchCooksCover,
        isInDevelopment: true,
        webUrl: 'https://example.com',
      ),
    );

    expect(find.text('In development'), findsOneWidget);
    expect(find.text('View preview'), findsOneWidget);
    // "Web app · Web" would repeat itself.
    expect(find.text('Web app'), findsOneWidget);
    expect(find.textContaining('· Web'), findsNothing);
  });

  testWidgets('a released web app links to its site', (tester) async {
    await _pumpCard(
      tester,
      const ProjectModel(
        name: 'Site',
        description: 'A site.',
        cover: AppAssets.masarCover,
        webUrl: 'https://example.com',
      ),
    );

    expect(find.text('Visit site'), findsOneWidget);
    expect(find.text('Web'), findsOneWidget);
  });

  testWidgets('an app without links says it is private', (tester) async {
    await _pumpCard(
      tester,
      const ProjectModel(
        name: 'Internal',
        description: 'Internal tool.',
        cover: AppAssets.masarCover,
      ),
    );

    expect(find.text('Private release'), findsOneWidget);
    expect(find.byType(OutlinedButton), findsNothing);
  });
}
