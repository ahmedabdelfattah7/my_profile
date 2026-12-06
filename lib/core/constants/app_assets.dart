/// Image paths. The photos and Better Hive's cover are placeholders until
/// the real images replace the files at the same paths. Covers are 16:9.
abstract final class AppAssets {
  static const String heroPhoto = 'assets/images/me/hero.png';
  static const String aboutPhoto = 'assets/images/me/about.png';

  /// The CV, served from `web/` next to the app rather than bundled.
  static const String cvFile = 'cv.pdf';

  static const String _projects = 'assets/images/projects';
  static const String myTubaCover = '$_projects/my_tuba.webp';
  static const String tubaBusinessCover = '$_projects/tuba_business.webp';
  static const String tubaPayCover = '$_projects/tubapay.webp';
  static const String kitchCover = '$_projects/kitch.webp';
  static const String kitchCooksCover = '$_projects/kitch_cooks.webp';
  static const String followMetricCover = '$_projects/follow_metric.webp';
  static const String masarCover = '$_projects/masar.webp';
  static const String betterHiveCover = '$_projects/better_hive.webp';
}
