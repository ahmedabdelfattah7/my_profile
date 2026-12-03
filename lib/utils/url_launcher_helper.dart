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

  static Future<void> _launch(Uri? uri) async {
    if (uri == null || !_allowedSchemes.contains(uri.scheme)) {
      debugPrint('Refusing to open a link with an unexpected scheme');
      return;
    }
    try {
      final launched = await launchUrl(
        uri,
        mode: uri.scheme == 'https'
            ? LaunchMode.externalApplication
            : LaunchMode.platformDefault,
      );
      if (!launched) debugPrint('Could not open ${uri.scheme} link');
    } on PlatformException catch (error) {
      debugPrint('Could not open ${uri.scheme} link: ${error.code}');
    }
  }
}
