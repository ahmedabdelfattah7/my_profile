import 'package:ahmed_abdelfattah/views/shared/hoverable.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final hovered = find.text('hovered');
  final resting = find.text('resting');

  Future<void> pumpHoverable(WidgetTester tester) => tester.pumpWidget(
    Directionality(
      textDirection: TextDirection.ltr,
      child: Center(
        child: Hoverable(
          builder: (context, isHovered, _) => SizedBox.square(
            dimension: 200,
            child: Text(isHovered ? 'hovered' : 'resting'),
          ),
        ),
      ),
    ),
  );

  testWidgets('a mouse hovers while it is over the widget', (tester) async {
    await pumpHoverable(tester);
    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    addTearDown(mouse.removePointer);

    await mouse.addPointer(location: Offset.zero);
    await mouse.moveTo(tester.getCenter(resting));
    await tester.pump();
    expect(hovered, findsOneWidget);

    await mouse.moveTo(Offset.zero);
    await tester.pump();
    expect(resting, findsOneWidget);
  });

  testWidgets('a touch hovers while pressed and briefly after it lifts', (
    tester,
  ) async {
    await pumpHoverable(tester);

    final finger = await tester.startGesture(tester.getCenter(resting));
    await tester.pump();
    expect(hovered, findsOneWidget);

    await finger.up();
    await tester.pump(Hoverable.touchLinger ~/ 2);
    expect(hovered, findsOneWidget);

    await tester.pump(Hoverable.touchLinger);
    expect(resting, findsOneWidget);
  });

  testWidgets('a touch that turns into a scroll stops hovering at once', (
    tester,
  ) async {
    await pumpHoverable(tester);

    final finger = await tester.startGesture(tester.getCenter(resting));
    await tester.pump();
    expect(hovered, findsOneWidget);

    await finger.moveBy(const Offset(0, -60));
    await tester.pump();
    expect(resting, findsOneWidget);

    await finger.up();
    await tester.pump(Hoverable.touchLinger);
    expect(resting, findsOneWidget);
  });
}
