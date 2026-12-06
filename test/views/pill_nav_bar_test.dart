import 'package:ahmed_abdelfattah/core/theme/app_theme.dart';
import 'package:ahmed_abdelfattah/models/portfolio_section.dart';
import 'package:ahmed_abdelfattah/views/portfolio/widgets/pill_nav_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

final _selected = <PortfolioSection>[];

Future<void> _pumpBar(WidgetTester tester, double width) async {
  tester.view
    ..physicalSize = Size(width, 800)
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final active = ValueNotifier(PortfolioSection.home);
  addTearDown(active.dispose);
  await tester.pumpWidget(
    MaterialApp(
      theme: AppTheme.light,
      home: Scaffold(
        body: Align(
          alignment: Alignment.topCenter,
          child: PillNavBar(activeSection: active, onSelect: _selected.add),
        ),
      ),
    ),
  );
}

Finder _inBar(String text) => find.descendant(
  of: find.byType(PillNavBar),
  matching: find.text(text),
);

void main() {
  setUp(_selected.clear);

  testWidgets('fits on one line at every width from 320 to 1440', (
    tester,
  ) async {
    for (var width = 320.0; width <= 1440; width += 10) {
      await _pumpBar(tester, width);
      expect(tester.takeException(), isNull, reason: 'overflow at $width');
    }
  });

  testWidgets('wide screens list the sections in the bar', (tester) async {
    await _pumpBar(tester, 1280);

    for (final section in PillNavBar.links) {
      expect(_inBar(section.label), findsOneWidget);
    }
    expect(_inBar('Contact Me'), findsOneWidget);
    expect(find.byTooltip('Menu'), findsNothing);
  });

  testWidgets('narrow screens move the sections into a menu', (tester) async {
    await _pumpBar(tester, 768);

    expect(_inBar('Projects'), findsNothing);
    expect(_inBar('Contact Me'), findsOneWidget);
    expect(find.byTooltip('Menu'), findsOneWidget);
  });

  testWidgets('the smallest phones fold Contact into the menu too', (
    tester,
  ) async {
    await _pumpBar(tester, 360);
    expect(_inBar('Contact Me'), findsNothing);

    await tester.tap(find.byTooltip('Menu'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(ListTile, 'Contact'));
    await tester.pumpAndSettle();

    expect(_selected, [PortfolioSection.contact]);
    expect(find.byType(BottomSheet), findsNothing);
  });

  testWidgets('the name takes you back to the top', (tester) async {
    final semantics = tester.ensureSemantics();
    await _pumpBar(tester, 1280);

    await tester.tap(find.bySemanticsLabel('Back to top'));

    expect(_selected, [PortfolioSection.home]);
    semantics.dispose();
  });

  testWidgets('each link selects its section', (tester) async {
    await _pumpBar(tester, 1280);

    for (final section in PillNavBar.links) {
      await tester.tap(_inBar(section.label));
    }
    await tester.tap(_inBar('Contact Me'));

    expect(_selected, [...PillNavBar.links, PortfolioSection.contact]);
  });
}
