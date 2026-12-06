/// The sections of the one-page portfolio, in scroll order.
/// Each one is also a deep-linkable route.
enum PortfolioSection {
  home(path: '/', label: 'Home'),
  projects(path: '/projects', label: 'Projects'),
  services(path: '/services', label: 'Services'),
  experience(path: '/experience', label: 'Experience'),
  about(path: '/about', label: 'About'),
  contact(path: '/contact', label: 'Contact');

  const PortfolioSection({required this.path, required this.label});

  final String path;
  final String label;

  /// Maps a URL path to a section, or `null` when the path is unknown.
  static PortfolioSection? fromPath(String path) {
    for (final section in values) {
      if (section.path == path) return section;
    }
    return null;
  }
}
