class ProjectModel {
  const ProjectModel({
    required this.name,
    required this.description,
    required this.cover,
    this.kind,
    this.metric,
    this.isFeatured = false,
    this.isInDevelopment = false,
    this.appStoreUrl,
    this.playStoreUrl,
    this.webUrl,
  });

  final String name;

  /// Optional qualifier shown next to the name, such as "Web app".
  final String? kind;
  final String description;

  /// Asset path of the cover image.
  final String cover;

  /// One verified figure worth a badge, such as "30,000+ active users".
  final String? metric;

  /// Shown in the first row; the rest appear behind "Check more projects".
  final bool isFeatured;

  /// Still being built; its link is a preview, not a release.
  final bool isInDevelopment;
  final String? appStoreUrl;
  final String? playStoreUrl;
  final String? webUrl;

  /// Where the app runs, from its links: "iOS · Android", "Web" or "".
  String get platforms => [
    if (appStoreUrl != null) 'iOS',
    if (playStoreUrl != null) 'Android',
    if (webUrl != null) 'Web',
  ].join(' · ');
}
