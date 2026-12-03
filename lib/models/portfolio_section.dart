/// The sections of the one-page portfolio, in scroll order.
/// Each one is also a deep-linkable route.
enum PortfolioSection {
  home(path: '/', label: 'Home'),
  projects(path: '/projects', label: 'Projects'),
  experience(path: '/experience', label: 'Experience'),
  about(path: '/about', label: 'About'),
  contact(path: '/contact', label: 'Contact');

  const PortfolioSection({required this.path, required this.label});

  final String path;
  final String label;

  /// Two-digit index shown in the navigation and section headers.
  String get number => (index + 1).toString().padLeft(2, '0');

  /// Maps a URL path to a section, or `null` when the path is unknown.
  static PortfolioSection? fromPath(String path) {
    for (final section in values) {
      if (section.path == path) return section;
    }
    return null;
  }
}
