import 'package:ahmed_abdelfattah/app.dart';
import 'package:ahmed_abdelfattah/core/router/app_router.dart';
import 'package:ahmed_abdelfattah/data/portfolio_data.dart';
import 'package:ahmed_abdelfattah/views/portfolio/widgets/pill_nav_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

Future<void> _pumpApp(
  WidgetTester tester, {
  Size size = const Size(1440, 900),
}) async {
  tester.view
    ..physicalSize = size
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(const ProviderScope(child: PortfolioApp()));
  await tester.pumpAndSettle();
}

/// Top of [finder] in window coordinates.
double _topOf(WidgetTester tester, Finder finder) =>
    tester.getTopLeft(finder).dy;

/// A link in the navigation bar, as opposed to the same label elsewhere.
Finder _navLink(String label) => find.descendant(
  of: find.byType(PillNavBar),
  matching: find.text(label),
);

/// Where a section title lands after navigation: just under the bar.
final Matcher _belowNavBar = inInclusiveRange(PillNavBar.height, 260);

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);
  setUp(() => appRouter.go('/'));

  testWidgets('renders every section with CV content', (tester) async {
    await _pumpApp(tester);

    expect(find.text('Ahmed Abdelfattah'), findsWidgets);
    expect(find.text('Available for hire'), findsOneWidget);
    expect(find.text('See my CV'), findsOneWidget);
    expect(find.textContaining('Mid-level'), findsNothing);
    expect(find.textContaining('Mid-Level'), findsNothing);
    for (final title in [
      'Featured projects',
      'What I work with',
      'My Experience',
      'About Me',
      'Ready to build your next app?',
    ]) {
      expect(find.text(title), findsOneWidget);
    }

    // Every skill group is a tile.
    for (final group in PortfolioData.skills) {
      expect(find.text(group.name), findsOneWidget);
    }

    // Tuba leads; Kitch is a role without dates.
    expect(PortfolioData.experience.first.company, 'Tuba');
    expect(find.text('Flutter Developer at Kitch'), findsOneWidget);
    final kitch = PortfolioData.experience.singleWhere(
      (role) => role.company == 'Kitch',
    );
    expect(kitch.period, isNull);
    expect(find.text('Remote'), findsWidgets);
    expect(find.text('30,000+ active users'), findsOneWidget);

    // Every volunteering role is listed.
    for (final role in PortfolioData.volunteering) {
      expect(find.textContaining(role.company), findsOneWidget);
    }
  });

  testWidgets('"Check more projects" reveals the rest of the apps', (
    tester,
  ) async {
    await _pumpApp(tester);
    final featured = PortfolioData.projects.where((p) => p.isFeatured);
    final more = PortfolioData.projects.where((p) => !p.isFeatured);

    for (final project in featured) {
      expect(find.text(project.name), findsOneWidget);
    }
    for (final project in more) {
      expect(find.text(project.name), findsNothing);
    }

    final toggle = find.text('Check more projects');
    await tester.ensureVisible(toggle);
    await tester.tap(toggle);
    await tester.pumpAndSettle();

    for (final project in more) {
      expect(find.text(project.name), findsOneWidget);
    }
    expect(find.text('In development'), findsOneWidget);
    expect(find.text('View preview'), findsOneWidget);
    expect(find.text('Show fewer projects'), findsOneWidget);
  });

  testWidgets('a service tile opens to list its skills', (tester) async {
    await _pumpApp(tester);
    final group = PortfolioData.skills.first;
    final skills = group.skills.join(' · ');
    expect(find.text(skills), findsNothing);

    final tile = find.text(group.name);
    await tester.ensureVisible(tile);
    await tester.tap(tile);
    await tester.pumpAndSettle();

    expect(find.text(skills), findsOneWidget);
  });

  testWidgets('navigation scrolls to the section and updates the URL', (
    tester,
  ) async {
    await _pumpApp(tester);
    final title = find.text('My Experience');
    expect(_topOf(tester, title), greaterThan(900));

    await tester.tap(_navLink('Experience'));
    await tester.pumpAndSettle();

    expect(_topOf(tester, title), _belowNavBar);
    expect(
      appRouter.routerDelegate.currentConfiguration.uri.path,
      '/experience',
    );
  });

  testWidgets('deep link opens the page scrolled to the section', (
    tester,
  ) async {
    appRouter.go('/services');
    await _pumpApp(tester);

    expect(_topOf(tester, find.text('What I work with')), _belowNavBar);
  });

  testWidgets('unknown paths fall back to home', (tester) async {
    appRouter.go('/does-not-exist');
    await _pumpApp(tester);

    expect(appRouter.routerDelegate.currentConfiguration.uri.path, '/');
  });

  for (final size in const [Size(375, 812), Size(768, 1024)]) {
    testWidgets('${size.width.toInt()}px: menu navigates and the page ends at '
        'the footer', (tester) async {
      await _pumpApp(tester, size: size);

      await tester.tap(find.byTooltip('Menu'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(ListTile, 'About'));
      await tester.pumpAndSettle();
      expect(find.byType(BottomSheet), findsNothing);
      expect(_topOf(tester, find.text('About Me')), _belowNavBar);

      // Nothing blocks the end of the page.
      await tester.drag(
        find.byType(SingleChildScrollView).first,
        const Offset(0, -6000),
      );
      await tester.pumpAndSettle();
      expect(
        tester.getBottomLeft(find.textContaining('Built with Flutter')).dy,
        lessThanOrEqualTo(size.height),
      );
      expect(tester.takeException(), isNull);
    });
  }
}
