import 'package:ahmed_abdelfattah/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// Pumps [child] alone in the app's theme, inside a scrolling page of
/// [size], and lets its entrance animations finish.
Future<void> pumpSection(
  WidgetTester tester,
  Widget child, {
  Size size = const Size(1280, 900),
}) async {
  tester.view
    ..physicalSize = size
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      theme: AppTheme.light,
      home: Scaffold(body: SingleChildScrollView(child: child)),
    ),
  );
  await tester.pumpAndSettle();
}
