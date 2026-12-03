class ProjectModel {
  const ProjectModel({
    required this.name,
    required this.description,
    required this.technologies,
    this.kind,
    this.isInDevelopment = false,
    this.appStoreUrl,
    this.playStoreUrl,
    this.webUrl,
  });

  final String name;

  /// Optional qualifier shown next to the name, such as "Web app".
  final String? kind;
  final String description;
  final List<String> technologies;

  /// Still being built; its link is a preview, not a release.
  final bool isInDevelopment;
  final String? appStoreUrl;
  final String? playStoreUrl;
  final String? webUrl;

  bool get isOnStores => appStoreUrl != null || playStoreUrl != null;
  bool get hasLinks => isOnStores || webUrl != null;

  /// Where the app runs, from its links: "iOS · Android", "Web" or "".
  String get platforms => [
    if (appStoreUrl != null) 'iOS',
    if (playStoreUrl != null) 'Android',
    if (webUrl != null) 'Web',
  ].join(' · ');
}

/// Apps built for one product or company, shown together.
class ProjectGroup {
  const ProjectGroup({
    required this.name,
    required this.summary,
    required this.projects,
    this.figure,
    this.figureLabel,
  });

  final String name;
  final String summary;
  final List<ProjectModel> projects;

  /// One verified number for the group, such as "30,000+", and what it counts.
  final String? figure;
  final String? figureLabel;
}
