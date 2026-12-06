import 'dart:ui' show Tristate;

import 'package:ahmed_abdelfattah/data/portfolio_data.dart';
import 'package:ahmed_abdelfattah/views/services/services_section.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/pump_section.dart';

/// Hover only shows on platforms driven by a mouse.
final _desktop = TargetPlatformVariant.only(TargetPlatform.macOS);

void main() {
  final group = PortfolioData.skills.first;
  final skills = find.text(group.skills.join(' · '));
  final tile = find.text(group.name);

  testWidgets('shows one closed tile per skill group', (tester) async {
    await pumpSection(tester, const ServicesSection());

    for (final group in PortfolioData.skills) {
      expect(find.text(group.name), findsOneWidget);
      expect(find.text(group.skills.join(' · ')), findsNothing);
    }
  });

  testWidgets('a tap opens a tile and a second tap closes it', (
    tester,
  ) async {
    await pumpSection(tester, const ServicesSection());

    await tester.tap(tile);
    await tester.pumpAndSettle();
    expect(skills, findsOneWidget);

    await tester.tap(tile);
    await tester.pumpAndSettle();
    expect(skills, findsNothing);
  });

  testWidgets('Enter opens a focused tile and Space closes it', (
    tester,
  ) async {
    await pumpSection(tester, const ServicesSection());

    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(skills, findsOneWidget);

    await tester.sendKeyEvent(LogicalKeyboardKey.space);
    await tester.pumpAndSettle();
    expect(skills, findsNothing);
  });

  testWidgets('hovering opens a tile until the mouse leaves', (tester) async {
    await pumpSection(tester, const ServicesSection());
    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    addTearDown(mouse.removePointer);
    await mouse.addPointer(location: Offset.zero);

    await mouse.moveTo(tester.getCenter(tile));
    await tester.pumpAndSettle();
    expect(skills, findsOneWidget);

    await mouse.moveTo(Offset.zero);
    await tester.pumpAndSettle();
    expect(skills, findsNothing);
  }, variant: _desktop);

  testWidgets('a click on a hovered, open tile closes it', (tester) async {
    await pumpSection(tester, const ServicesSection());
    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    addTearDown(mouse.removePointer);
    await mouse.addPointer(location: Offset.zero);

    await mouse.moveTo(tester.getCenter(tile));
    await tester.pumpAndSettle();
    expect(skills, findsOneWidget);
    await tester.tap(tile, kind: PointerDeviceKind.mouse);
    await tester.pumpAndSettle();

    expect(skills, findsNothing);
  }, variant: _desktop);

  testWidgets('tells screen readers whether a tile is open', (tester) async {
    final semantics = tester.ensureSemantics();
    await pumpSection(tester, const ServicesSection());

    expect(
      tester.getSemantics(tile),
      matchesSemantics(
        label: group.name,
        isButton: true,
        hasExpandedState: true,
        isFocusable: true,
        hasTapAction: true,
        hasFocusAction: true,
      ),
    );

    await tester.tap(tile);
    await tester.pumpAndSettle();
    expect(
      tester.getSemantics(tile).flagsCollection.isExpanded,
      Tristate.isTrue,
    );
    semantics.dispose();
  });
}
