/// Image paths. The photos and project covers are placeholders until the
/// real images replace the files at the same paths.
abstract final class AppAssets {
  static const String heroPhoto = 'assets/images/me/hero.png';
  static const String aboutPhoto = 'assets/images/me/about.png';

  /// The CV, served from `web/` next to the app rather than bundled.
  static const String cvFile = 'cv.pdf';

  static const String _projects = 'assets/images/projects';
  static const String myTubaCover = '$_projects/my_tuba.png';
  static const String tubaBusinessCover = '$_projects/tuba_business.png';
  static const String tubaPayCover = '$_projects/tubapay.png';
  static const String kitchCover = '$_projects/kitch.png';
  static const String kitchCooksCover = '$_projects/kitch_cooks.png';
  static const String followMetricCover = '$_projects/follow_metric.png';
  static const String masarCover = '$_projects/masar.png';
  static const String betterHiveCover = '$_projects/better_hive.png';
}
