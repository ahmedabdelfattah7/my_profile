class ExperienceModel {
  const ExperienceModel({
    required this.role,
    required this.company,
    required this.highlights,
    this.location,
    this.period,
    this.isCurrent = false,
  });

  final String role;
  final String company;
  final String? location;

  /// Dates of the role, such as "Sep 2024 – Present". Left out when a
  /// role is listed without dates.
  final String? period;
  final bool isCurrent;
  final List<String> highlights;
}
