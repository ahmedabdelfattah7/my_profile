import 'package:ahmed_abdelfattah/app.dart';
import 'package:ahmed_abdelfattah/core/router/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

/// Phones, tablets and laptops, portrait and landscape.
const List<Size> _screens = [
  Size(320, 568), // iPhone SE (1st gen)
  Size(360, 740), // small Android
  Size(375, 667), // iPhone SE
  Size(390, 844), // iPhone 13–15
  Size(430, 932), // iPhone Pro Max
  Size(600, 960), // small tablet
  Size(667, 375), // phone, landscape
  Size(768, 1024), // iPad mini
  Size(844, 390), // phone, landscape
  Size(1024, 768), // iPad, landscape
  Size(1024, 1366), // iPad Pro
  Size(1180, 820), // iPad Air, landscape
  Size(1280, 800), // laptop
  Size(1440, 900), // desktop
  Size(1920, 1080), // large desktop
];

/// The default text size and two larger ones readers may choose.
const List<double> _textScales = [1, 1.3, 2];

void main() {
  for (final scale in _textScales) {
    for (final screen in _screens) {
      final name = '${screen.width.toInt()}x${screen.height.toInt()}';
      testWidgets('$name with text at ${scale}x lays out without overflow', (
        tester,
      ) async {
        appRouter.go('/');
        tester.view
          ..physicalSize = screen
          ..devicePixelRatio = 1;
        tester.platformDispatcher.textScaleFactorTestValue = scale;
        addTearDown(tester.view.reset);
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

        await tester.pumpWidget(const ProviderScope(child: PortfolioApp()));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);

        // The longest states: every project shown and a skill tile open.
        final more = find.text('Check more projects');
        await tester.ensureVisible(more);
        await tester.tap(more);
        await tester.pumpAndSettle();
        final tile = find.text('Testing');
        await tester.ensureVisible(tile);
        await tester.tap(tile);
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      });
    }
  }
}
