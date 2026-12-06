import 'package:ahmed_abdelfattah/core/constants/app_assets.dart';
import 'package:ahmed_abdelfattah/core/theme/app_colors.dart';
import 'package:ahmed_abdelfattah/core/theme/app_theme.dart';
import 'package:ahmed_abdelfattah/models/project_model.dart';
import 'package:ahmed_abdelfattah/views/projects/widgets/project_card.dart';
import 'package:ahmed_abdelfattah/views/shared/doodles.dart';
import 'package:ahmed_abdelfattah/views/shared/reveal.dart';
import 'package:ahmed_abdelfattah/views/shared/sticker_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

const _project = ProjectModel(
  name: 'App',
  description: 'An app.',
  cover: AppAssets.kitchCover,
  metric: '30,000+ active users',
  appStoreUrl: 'https://apps.apple.com/app/id1',
);

/// Pumps [child] without letting its animations run.
Future<void> _pump(WidgetTester tester, Widget child) async {
  tester.view
    ..physicalSize = const Size(800, 900)
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      theme: AppTheme.light,
      home: Scaffold(body: SingleChildScrollView(child: child)),
    ),
  );
}

const _card = Reveal(
  child: SizedBox(
    width: 380,
    height: 620,
    child: ProjectCard(project: _project, color: AppColors.sky, tilt: -2),
  ),
);

/// Every transform between [finder] and the root, as one matrix.
Matrix4 _transformOf(WidgetTester tester, Finder finder) =>
    tester.renderObject<RenderBox>(finder).getTransformTo(null);

void main() {
  group('the metric badge', () {
    testWidgets('counts up to its figure without changing size', (
      tester,
    ) async {
      await _pump(tester, _card);
      await tester.pump(const Duration(milliseconds: 700));

      final counting = find.textContaining(RegExp(r'^[\d,]+\+ active users$'));
      final midway = tester.widgetList<Text>(counting).last.data!;
      expect(midway, isNot('30,000+ active users'));
      final badge = find.ancestor(
        of: counting.last,
        matching: find.byType(DecoratedBox),
      );
      final midwaySize = tester.getSize(badge.first);

      await tester.pumpAndSettle();
      expect(find.text('30,000+ active users'), findsOneWidget);
      expect(tester.getSize(badge.first), midwaySize);
    });
  });

  testWidgets('a tilted card starts turned the other way and settles', (
    tester,
  ) async {
    await _pump(tester, _card);
    await tester.pump(const Duration(milliseconds: 16));
    final sticker = find.byType(StickerCard);
    final start = _transformOf(tester, sticker);

    await tester.pumpAndSettle();
    expect(_transformOf(tester, sticker), isNot(start));
  });

  testWidgets('sparkles pop in from nothing', (tester) async {
    await _pump(tester, const Reveal(child: Sparkle(color: AppColors.pink)));
    final transforms = find.descendant(
      of: find.byType(Sparkle),
      matching: find.byType(Transform),
    );

    await tester.pump(const Duration(milliseconds: 16));
    final scale = tester.widget<Transform>(transforms.last).transform;
    expect(scale.storage[0], 0); // x scale

    // At rest the sparkle is drawn as is, with no transform left.
    await tester.pumpAndSettle();
    expect(transforms, findsNothing);
  });

  testWidgets('with reduced motion everything shows at once', (tester) async {
    tester.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(disableAnimations: true);
    addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);

    await _pump(
      tester,
      const Column(
        children: [
          _card,
          Reveal(child: Sparkle(color: AppColors.pink)),
          Reveal(child: DoodleArrow()),
        ],
      ),
    );
    await tester.pump();

    expect(find.text('30,000+ active users'), findsOneWidget);
    expect(tester.binding.hasScheduledFrame, isFalse);
  });
}
