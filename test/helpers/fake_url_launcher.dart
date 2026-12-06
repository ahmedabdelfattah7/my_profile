import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';
import 'package:url_launcher_platform_interface/url_launcher_platform_interface.dart';

/// A link the app asked the platform to open.
typedef LaunchedLink = ({String url, PreferredLaunchMode mode, String? window});

/// Records links instead of opening them.
class FakeUrlLauncher extends Fake
    with MockPlatformInterfaceMixin
    implements UrlLauncherPlatform {
  final List<LaunchedLink> launched = [];

  /// What the platform answers: `true` opened, `false` refused.
  bool result = true;

  /// Thrown instead of answering, when set.
  PlatformException? error;

  @override
  Future<bool> launchUrl(String url, LaunchOptions options) async {
    if (error case final error?) throw error;
    launched.add((
      url: url,
      mode: options.mode,
      window: options.webOnlyWindowName,
    ));
    return result;
  }

  @override
  Future<bool> supportsMode(PreferredLaunchMode mode) async => true;
}

/// Installs a fresh [FakeUrlLauncher] for the current test and returns it.
FakeUrlLauncher installFakeUrlLauncher() {
  final previous = UrlLauncherPlatform.instance;
  final fake = FakeUrlLauncher();
  UrlLauncherPlatform.instance = fake;
  addTearDown(() => UrlLauncherPlatform.instance = previous);
  return fake;
}
