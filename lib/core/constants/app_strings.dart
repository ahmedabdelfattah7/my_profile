/// Identity and contact details, taken from the CV.
abstract final class AppStrings {
  static const String name = 'Ahmed Abdelfattah';
  static const String firstName = 'Ahmed';
  static const String title = 'Mobile Software Engineer · Flutter Developer';

  /// Where the site is deployed, for links that must work outside it.
  static const String siteUrl =
      'https://ahmedabdelfattah7.github.io/my_profile/';

  static const String email = 'ahmadabdelfattahahmad97@gmail.com';
  static const String phone = '+20 155 076 9320';
  static const String location = 'Cairo, Egypt';
  static const String linkedinUrl =
      'https://www.linkedin.com/in/ahmad-abdelfattah';
  static const String githubUrl = 'https://github.com/ahmedabdelfattah7';

  /// Hero introduction: the first two sentences of the CV summary.
  static const String intro =
      'Flutter Developer with 4+ years building production-grade iOS and '
      'Android apps. Key technical contributor to the Tuba ecosystem and '
      'architect of Kitch.';

  static const String summary =
      'Flutter Developer with 4+ years building production-grade iOS and '
      r'Android apps. Key technical contributor to the Tuba ecosystem ($8M '
      'funding) and architect of Kitch, serving 30,000+ active users. Skilled '
      'in Clean Architecture, BLoC/GetX, Firebase, and CI/CD — delivering '
      'scalable mobile products across diverse domains.';

  static const String availability =
      "I'm available for freelancing and full-time roles.";

  /// WhatsApp chat link built from [phone].
  static String get whatsappUrl =>
      'https://wa.me/${phone.replaceAll(RegExp(r'\D'), '')}';
}
