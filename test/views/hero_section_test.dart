import 'package:ahmed_abdelfattah/core/constants/app_strings.dart';
import 'package:ahmed_abdelfattah/models/portfolio_section.dart';
import 'package:ahmed_abdelfattah/views/home/widgets/hero_section.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/fake_url_launcher.dart';
import '../helpers/pump_section.dart';

void main() {
  final navigated = <PortfolioSection>[];
  setUp(navigated.clear);

  Future<void> pumpHero(WidgetTester tester) => pumpSection(
    tester,
    HeroSection(minHeight: 700, onNavigate: navigated.add),
  );

  testWidgets('introduces Ahmed', (tester) async {
    await pumpHero(tester);

    expect(find.text('Available for hire'), findsOneWidget);
    expect(find.text(AppStrings.intro), findsOneWidget);
    expect(find.text(AppStrings.location), findsOneWidget);
  });

  testWidgets('"See my CV" opens the CV', (tester) async {
    final launcher = installFakeUrlLauncher();
    await pumpHero(tester);

    await tester.tap(find.text('See my CV'));
    await tester.pump();

    expect(launcher.launched.single.url, '${AppStrings.siteUrl}ahmed_abdelfattah_flutter_developer.pdf');
  });

  testWidgets('"See my Projects" goes to the projects', (tester) async {
    await pumpHero(tester);

    await tester.tap(find.text('See my Projects'));
    await tester.pump();

    expect(navigated, [PortfolioSection.projects]);
  });
}
