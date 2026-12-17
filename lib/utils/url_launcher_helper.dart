import 'package:ahmed_abdelfattah/core/constants/app_strings.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

abstract final class UrlLauncherHelper {
  static const Set<String> _allowedSchemes = {'https', 'mailto', 'tel'};

  static Future<void> openUrl(String url) => _launch(Uri.tryParse(url));

  static Future<void> openEmail(String email) =>
      _launch(Uri(scheme: 'mailto', path: email));

  static Future<void> openPhone(String phone) =>
      _launch(Uri(scheme: 'tel', path: phone.replaceAll(' ', '')));

  /// Opens a file deployed next to the app, such as the CV PDF, in a new tab.
  ///
  /// On the web [fileName] stays relative, so the browser resolves it
  /// against the page's base href under any deployment path. Elsewhere it
  /// points at the deployed site.
  static Future<void> openSiteFile(String fileName) => kIsWeb
      ? _open(Uri(path: fileName), windowName: '_blank')
      : _launch(Uri.parse(AppStrings.siteUrl).resolve(fileName));

  static Future<void> _launch(Uri? uri) async {
    if (uri == null || !_allowedSchemes.contains(uri.scheme)) {
      debugPrint('Refusing to open a link with an unexpected scheme');
      return;
    }
    await _open(
      uri,
      mode: uri.scheme == 'https'
          ? LaunchMode.externalApplication
          : LaunchMode.platformDefault,
    );
  }

  static Future<void> _open(
    Uri uri, {
    LaunchMode mode = LaunchMode.platformDefault,
    String? windowName,
  }) async {
    try {
      final launched = await launchUrl(
        uri,
        mode: mode,
        webOnlyWindowName: windowName,
      );
      if (!launched) debugPrint('Could not open the link');
    } on PlatformException catch (error) {
      debugPrint('Could not open the link: ${error.code}');
    }
  }
}
