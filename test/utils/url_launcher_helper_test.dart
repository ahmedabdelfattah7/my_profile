import 'package:ahmed_abdelfattah/core/constants/app_strings.dart';
import 'package:ahmed_abdelfattah/utils/url_launcher_helper.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:url_launcher_platform_interface/url_launcher_platform_interface.dart';

import '../helpers/fake_url_launcher.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late FakeUrlLauncher launcher;

  setUp(() => launcher = installFakeUrlLauncher());

  group('openUrl', () {
    test('opens https links outside the app', () async {
      await UrlLauncherHelper.openUrl('https://example.com/a');

      expect(launcher.launched.single.url, 'https://example.com/a');
      expect(
        launcher.launched.single.mode,
        PreferredLaunchMode.externalApplication,
      );
    });

    test('refuses other schemes and malformed links', () async {
      for (final url in [
        'http://example.com',
        'javascript:alert(1)',
        'file:///etc/passwd',
        'intent://x',
        'not a url',
        'https://[',
      ]) {
        await UrlLauncherHelper.openUrl(url);
      }

      expect(launcher.launched, isEmpty);
    });

    test('survives the platform refusing or failing', () async {
      launcher.result = false;
      await expectLater(
        UrlLauncherHelper.openUrl('https://example.com'),
        completes,
      );

      launcher.error = PlatformException(code: 'ACTIVITY_NOT_FOUND');
      await expectLater(
        UrlLauncherHelper.openUrl('https://example.com'),
        completes,
      );
    });
  });

  test('openEmail builds a mailto link', () async {
    await UrlLauncherHelper.openEmail('me@example.com');

    expect(launcher.launched.single.url, 'mailto:me@example.com');
    expect(launcher.launched.single.mode, PreferredLaunchMode.platformDefault);
  });

  test('openPhone drops the spaces', () async {
    await UrlLauncherHelper.openPhone('+20 155 076 9320');

    expect(launcher.launched.single.url, 'tel:+201550769320');
  });

  test('openSiteFile points at the deployed site outside the web', () async {
    await UrlLauncherHelper.openSiteFile('cv.pdf');

    expect(launcher.launched.single.url, '${AppStrings.siteUrl}cv.pdf');
  });

  test('the WhatsApp link holds only the digits of the phone', () {
    expect(AppStrings.whatsappUrl, 'https://wa.me/201550769320');
  });
}
