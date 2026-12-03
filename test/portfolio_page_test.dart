import 'package:ahmed_abdelfattah/app.dart';
import 'package:ahmed_abdelfattah/core/router/app_router.dart';
import 'package:ahmed_abdelfattah/data/portfolio_data.dart';
import 'package:ahmed_abdelfattah/views/shared/nav_item.dart';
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

/// Top of [finder] relative to the scroll viewport's top edge.
double _topOf(WidgetTester tester, Finder finder) =>
    tester.getTopLeft(finder).dy;

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);
  setUp(() => appRouter.go('/'));

  testWidgets('renders every section with CV content and no Mid-level title', (
    tester,
  ) async {
    await _pumpApp(tester);

    expect(find.text('Ahmed Abdelfattah'), findsWidgets);
    expect(
      find.text('Mobile Software Engineer · Flutter Developer'),
      findsOneWidget,
    );
    expect(find.textContaining('Mid-level'), findsNothing);
    expect(find.textContaining('Mid-Level'), findsNothing);

    for (final title in [
      'Selected work',
      "Where I've worked",
      'About me',
      "Let's work together",
    ]) {
      expect(find.text(title), findsOneWidget);
    }
    for (final project in PortfolioData.projects) {
      expect(find.text(project.name), findsWidgets);
    }
    expect(find.text('IEEE Victoris 4.0'), findsOneWidget);
    expect(find.text('In development'), findsOneWidget);
    expect(find.text('View preview'), findsOneWidget);

    // Kitch is a role without dates; Tuba leads.
    expect(find.textContaining('Jul 2025'), findsNothing);
    expect(PortfolioData.experience.first.company, 'Tuba');
    final kitch = PortfolioData.experience.singleWhere(
      (role) => role.company == 'Kitch',
    );
    expect(kitch.period, isNull);
    expect(kitch.isCurrent, isFalse);
  });

  testWidgets('navigation scrolls to the section and updates the URL', (
    tester,
  ) async {
    await _pumpApp(tester);
    final title = find.text("Where I've worked");
    expect(_topOf(tester, title), greaterThan(900));

    await tester.tap(
      find.descendant(
        of: find.byType(NavItem),
        matching: find.text('Experience'),
      ),
    );
    await tester.pumpAndSettle();

    expect(_topOf(tester, title), inInclusiveRange(0, 300));
    expect(
      appRouter.routerDelegate.currentConfiguration.uri.path,
      '/experience',
    );
  });

  testWidgets('terminal commands print data, navigate and switch theme', (
    tester,
  ) async {
    await _pumpApp(tester);
    final input = find.byType(TextField);

    await tester.enterText(input, 'whoami');
    await tester.testTextInput.receiveAction(TextInputAction.go);
    await tester.pump();
    expect(find.text('Cairo, Egypt'), findsWidgets);

    await tester.enterText(input, 'theme');
    await tester.testTextInput.receiveAction(TextInputAction.go);
    await tester.pumpAndSettle();
    expect(Theme.of(tester.element(input)).brightness, Brightness.dark);

    await tester.enterText(input, 'cd experience');
    await tester.testTextInput.receiveAction(TextInputAction.go);
    await tester.pumpAndSettle();
    expect(
      _topOf(tester, find.text("Where I've worked")),
      inInclusiveRange(0, 300),
    );
    expect(
      appRouter.routerDelegate.currentConfiguration.uri.path,
      '/experience',
    );
  });

  testWidgets('terminal keeps its session when the hero layout changes', (
    tester,
  ) async {
    await _pumpApp(tester);
    // Output only this command prints, so it can't match a quick chip.
    const output = 'location  Cairo, Egypt';
    await tester.enterText(find.byType(TextField), 'contact');
    await tester.testTextInput.receiveAction(TextInputAction.go);
    await tester.pumpAndSettle();
    expect(find.text(output), findsOneWidget);

    // Narrower than the hero's split breakpoint: the terminal moves under
    // the intro.
    tester.view.physicalSize = const Size(800, 1000);
    await tester.pumpAndSettle();

    expect(find.text(output), findsOneWidget);
  });

  testWidgets('deep link opens the page scrolled to the section', (
    tester,
  ) async {
    appRouter.go('/about');
    await _pumpApp(tester);

    expect(_topOf(tester, find.text('About me')), inInclusiveRange(0, 300));
  });

  testWidgets('unknown paths fall back to home', (tester) async {
    appRouter.go('/does-not-exist');
    await _pumpApp(tester);

    expect(appRouter.routerDelegate.currentConfiguration.uri.path, '/');
  });

  testWidgets('phone layout uses the drawer and scrolls to the end', (
    tester,
  ) async {
    await _pumpApp(tester, size: const Size(390, 844));

    expect(find.byTooltip('Open navigation'), findsOneWidget);
    await tester.tap(find.byTooltip('Open navigation'));
    await tester.pumpAndSettle();
    await tester.tap(
      find.descendant(of: find.byType(NavItem), matching: find.text('Contact')),
    );
    await tester.pumpAndSettle();

    expect(find.byType(Drawer), findsNothing);
    expect(
      _topOf(tester, find.text("Let's work together")),
      inInclusiveRange(0, 300),
    );

    // Nothing blocks the end of the page.
    await tester.drag(
      find.byType(SingleChildScrollView).first,
      const Offset(0, -3000),
    );
    await tester.pumpAndSettle();
    expect(
      tester.getBottomLeft(find.text('Built with Flutter')).dy,
      lessThanOrEqualTo(844),
    );
    expect(tester.takeException(), isNull);
  });
}
