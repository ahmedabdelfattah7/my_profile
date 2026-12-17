/// Image paths. Project covers are 16:9; the hero photo is 5:4 and the
/// About photo 4:5, matching their frames.
abstract final class AppAssets {
  static const String heroPhoto = 'assets/images/me/hero.webp';
  static const String aboutPhoto = 'assets/images/me/about.webp';

  /// The CV, served from `web/` next to the app rather than bundled.
  static const String cvFile = 'ahmed_abdelfattah_flutter_developer.pdf';

  static const String _projects = 'assets/images/projects';
  static const String myTubaCover = '$_projects/my_tuba.webp';
  static const String tubaBusinessCover = '$_projects/tuba_business.webp';
  static const String tubaPayCover = '$_projects/tubapay.webp';
  static const String kitchCover = '$_projects/kitch.webp';
  static const String kitchCooksCover = '$_projects/kitch_cooks.webp';
  static const String followMetricCover = '$_projects/follow_metric.webp';
  static const String masarCover = '$_projects/masar.webp';
}
