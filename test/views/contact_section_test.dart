import 'package:ahmed_abdelfattah/core/constants/app_strings.dart';
import 'package:ahmed_abdelfattah/models/portfolio_section.dart';
import 'package:ahmed_abdelfattah/views/contact/contact_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/fake_url_launcher.dart';
import '../helpers/pump_section.dart';

void main() {
  final navigated = <PortfolioSection>[];
  final copied = <String>[];

  /// Answers clipboard writes the way the platform does, or fails them.
  void stubClipboard(WidgetTester tester, {bool fail = false}) {
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        if (call.method != 'Clipboard.setData') return null;
        if (fail) throw PlatformException(code: 'denied');
        copied.add((call.arguments as Map)['text'] as String);
        return null;
      },
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        null,
      ),
    );
  }

  Future<void> pumpContact(WidgetTester tester) => pumpSection(
    tester,
    ContactSection(contentWidth: 1136, onNavigate: navigated.add),
  );

  setUp(() {
    navigated.clear();
    copied.clear();
  });

  testWidgets('copies the email and confirms it', (tester) async {
    stubClipboard(tester);
    await pumpContact(tester);

    await tester.tap(find.byTooltip('Copy email'));
    await tester.pump();

    expect(copied, [AppStrings.email]);
    expect(find.text('Email copied'), findsOneWidget);
  });

  testWidgets('copies the phone number', (tester) async {
    stubClipboard(tester);
    await pumpContact(tester);

    await tester.tap(find.byTooltip('Copy phone'));
    await tester.pump();

    expect(copied, [AppStrings.phone]);
    expect(find.text('Phone copied'), findsOneWidget);
  });

  testWidgets('says so when the browser refuses the clipboard', (
    tester,
  ) async {
    stubClipboard(tester, fail: true);
    await pumpContact(tester);

    await tester.tap(find.byTooltip('Copy email'));
    await tester.pump();

    expect(find.text('Could not copy the email'), findsOneWidget);
    expect(find.text('Email copied'), findsNothing);
  });

  testWidgets('"Contact Me" starts an email', (tester) async {
    final launcher = installFakeUrlLauncher();
    await pumpContact(tester);

    await tester.tap(find.text('Contact Me'));
    await tester.pump();

    expect(launcher.launched.single.url, 'mailto:${AppStrings.email}');
  });

  testWidgets('footer links navigate to their section', (tester) async {
    await pumpContact(tester);

    await tester.tap(find.text('About'));
    await tester.tap(find.text('Projects'));

    expect(navigated, [PortfolioSection.about, PortfolioSection.projects]);
  });

  testWidgets('the footer is signed with love', (tester) async {
    final semantics = tester.ensureSemantics();
    await pumpContact(tester);

    expect(find.textContaining('Built with Flutter and'), findsOneWidget);
    expect(find.byIcon(Icons.favorite), findsOneWidget);
    expect(
      find.bySemanticsLabel(RegExp(r'Built with Flutter and\s+love')),
      findsOneWidget,
    );
    semantics.dispose();
  });
}
