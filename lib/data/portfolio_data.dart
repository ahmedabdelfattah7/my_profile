import 'package:ahmed_abdelfattah/models/experience_model.dart';
import 'package:ahmed_abdelfattah/models/project_model.dart';
import 'package:ahmed_abdelfattah/models/skill_model.dart';

/// Portfolio content. Every entry mirrors the CV; links come from the CV's
/// own hyperlinks.
abstract final class PortfolioData {
  /// Roles, Tuba first. Kitch is listed without dates.
  static const List<ExperienceModel> experience = [
    ExperienceModel(
      role: 'Flutter Developer',
      company: 'Tuba',
      location: 'Saudi Arabia',
      period: 'Sep 2024 – Present',
      isCurrent: true,
      highlights: [
        r'Developed two core production mobile apps — My Tuba and Tuba Business — that served as the technical foundation for the company securing $8M in funding.',
        'Built real-time healthcare tracking and insurance management features for corporate and SME clients across iOS and Android.',
        'Integrated Firebase Auth, Firestore, FCM push notifications, and Crashlytics for real-time error monitoring and user engagement.',
        'Collaborated with cross-functional teams in Agile sprints; participated in code reviews enforcing SOLID principles and established design patterns.',
      ],
    ),
    ExperienceModel(
      role: 'Flutter Developer',
      company: 'Kitch',
      location: 'Remote',
      highlights: [
        'Architected the recipe discovery and meal planning app, serving 30,000+ active users on App Store and Google Play.',
        'Led full migration of legacy codebase to Clean Architecture with GetX state management, significantly improving scalability and reducing technical debt.',
        'Optimized UI performance and resolved rendering bottlenecks to improve app stability under increased user traffic.',
        'Integrated AppsFlyer SDK for attribution and deep-link handling; set up Flutter Flavors for dev/staging/production environment separation.',
      ],
    ),
    ExperienceModel(
      role: 'Flutter Developer',
      company: 'Qader',
      location: 'Egypt',
      period: 'Feb 2024 – Sep 2024',
      highlights: [
        'Built and maintained outsourced mobile applications across multiple industry verticals, each delivered to App Store and Google Play.',
        'Implemented multi-module feature-first architecture to scale complex applications and support parallel team development.',
        'Integrated REST APIs using Dio and Retrofit with JSON serialization via Freezed for type-safe data handling.',
      ],
    ),
    ExperienceModel(
      role: 'Freelance Flutter Developer',
      company: 'Self-employed',
      location: 'Remote',
      period: 'Mar 2023 – Feb 2024',
      highlights: [
        'Designed and delivered multiple Flutter applications across e-commerce, healthcare, and productivity domains for various clients.',
        'Refactored a 4-year-old legacy production app, improving performance and maintainability by migrating local storage to Hive and modernizing the architecture.',
        'Configured Fastlane for automated iOS and Android deployment pipelines, significantly reducing manual release effort.',
        'Worked directly with clients to gather requirements, define scope, and deliver iterative releases.',
      ],
    ),
  ];

  static const List<ProjectGroup> projectGroups = [
    ProjectGroup(
      name: 'Tuba',
      summary:
          'Healthcare, insurance and payments apps for individuals and companies in Saudi Arabia.',
      projects: [
        ProjectModel(
          name: 'My Tuba',
          description:
              'Real-time healthcare and insurance management platform for individual users.',
          technologies: ['Flutter', 'Clean Architecture', 'GetX'],
          appStoreUrl: 'https://apps.apple.com/eg/app/my-tuba/id6748878350',
          playStoreUrl:
              'https://play.google.com/store/apps/details?id=com.tuba.health',
        ),
        ProjectModel(
          name: 'Tuba Business',
          description:
              'B2B platform enabling enterprises to manage employee healthcare benefits.',
          technologies: ['Flutter', 'Clean Architecture', 'GetX', 'RBAC'],
          appStoreUrl:
              'https://apps.apple.com/eg/app/tuba-business-%D8%B7%D9%88%D8%A8%D9%8A-%D9%84%D9%84%D8%B4%D8%B1%D9%83%D8%A7%D8%AA/id6755146712',
          playStoreUrl:
              'https://play.google.com/store/apps/details?id=com.tuba.health.company',
        ),
        ProjectModel(
          name: 'TubaPay',
          description:
              'A healthcare payments app in Riyadh that enables users to discover healthcare providers, compare service discounts, securely pay through SMS payment links, and track orders, refunds, and savings.',
          technologies: ['Flutter', 'Payments'],
          appStoreUrl: 'https://apps.apple.com/eg/app/tubapay/id6829787364',
          playStoreUrl:
              'https://play.google.com/store/apps/details?id=com.tuba.pay.company',
        ),
      ],
    ),
    ProjectGroup(
      name: 'Kitch',
      summary:
          'Recipe discovery and meal planning, plus the admin dashboard that runs it.',
      figure: '30,000+',
      figureLabel: 'Active users',
      projects: [
        ProjectModel(
          name: 'Kitch',
          description:
              'Recipe discovery, meal planning, and personalized recommendation app — 30,000+ active users. Led full architecture migration.',
          technologies: [
            'Flutter',
            'GetX',
            'Firebase',
            'Clean Architecture',
            'Dio',
            'Drift',
          ],
          appStoreUrl:
              'https://apps.apple.com/eg/app/kitch-%D9%83%D9%8A%D8%AA%D8%B4/id6743743762',
          playStoreUrl:
              'https://play.google.com/store/apps/details?id=com.app.kitch',
        ),
        ProjectModel(
          name: 'Kitch Cooks',
          kind: 'Web app',
          isInDevelopment: true,
          description:
              'Enterprise Flutter Web admin dashboard built with BLoC & Clean Architecture, featuring real-time analytics, English/Arabic RTL support, and Vercel cloud deployment.',
          technologies: ['Flutter Web', 'BLoC', 'Clean Architecture', 'Vercel'],
          webUrl: 'https://kitch-admin-dashboard.vercel.app',
        ),
      ],
    ),
    ProjectGroup(
      name: 'Attendance & HR',
      summary:
          'Staff attendance and HR tools built on biometric authentication.',
      projects: [
        ProjectModel(
          name: 'Follow Metric',
          description:
              'Multi-biometric staff attendance tracking with business intelligence dashboard.',
          technologies: ['Flutter', 'Biometrics', 'Analytics'],
          playStoreUrl:
              'https://play.google.com/store/apps/details?id=com.NEN.FolowMetric',
        ),
        ProjectModel(
          name: 'Better Hive',
          description:
              'Attendance and HR management system with biometric authentication.',
          technologies: ['Flutter', 'Biometrics', 'HR'],
        ),
      ],
    ),
  ];

  /// Every project, in the order of [projectGroups].
  static List<ProjectModel> get projects => [
    for (final group in projectGroups) ...group.projects,
  ];

  static const List<SkillGroup> skills = [
    SkillGroup(name: 'Languages & frameworks', skills: ['Dart', 'Flutter SDK']),
    SkillGroup(
      name: 'Architecture & patterns',
      skills: [
        'Clean Architecture',
        'Domain-Driven Design',
        'MVVM',
        'MVC',
        'TDD',
        'SOLID',
      ],
    ),
    SkillGroup(
      name: 'State management',
      skills: ['BLoC / Cubit', 'GetX', 'Riverpod', 'Provider'],
    ),
    SkillGroup(
      name: 'Networking',
      skills: ['REST APIs', 'GraphQL', 'Dio', 'Http'],
    ),
    SkillGroup(
      name: 'Firebase',
      skills: [
        'Authentication',
        'Firestore',
        'Cloud Messaging',
        'Crashlytics',
        'Analytics',
        'App Distribution',
        'Remote Config',
      ],
    ),
    SkillGroup(name: 'Local storage', skills: ['Hive', 'Drift', 'SQflite']),
    SkillGroup(
      name: 'CI/CD & DevOps',
      skills: [
        'Fastlane',
        'GitHub Actions',
        'GitLab CI',
        'Codemagic',
        'Firebase App Distribution',
        'Flutter Flavors',
      ],
    ),
    SkillGroup(
      name: 'Native & platform',
      skills: [
        'Android',
        'iOS',
        'Method Channels',
        'Deep Linking',
        'Universal Links',
        'App Schemes',
      ],
    ),
    SkillGroup(
      name: 'Testing',
      skills: ['Unit testing', 'Widget testing', 'Integration testing'],
    ),
    SkillGroup(
      name: 'Tools',
      skills: [
        'Git',
        'GitHub',
        'GitLab',
        'Google Maps',
        'AppsFlyer SDK',
        'Flutter DevTools',
      ],
    ),
  ];

  static const List<String> softSkills = [
    'Agile teamwork',
    'Code review & technical feedback',
    'Client communication',
    'Technical judgment',
    'Attention to detail',
  ];

  static const String educationDegree =
      'Bachelor of Science in Computer Science';
  static const String educationSchool = 'Suez Canal University · Class of 2022';

  static const ExperienceModel volunteering = ExperienceModel(
    role: 'Technical Judge',
    company: 'IEEE Victoris 4.0',
    period: 'Sep 2025',
    highlights: [
      'Selected as a technical judge for a premier international engineering competition; evaluated software architecture, code quality, and business viability across 20+ student projects.',
    ],
  );

  /// Apps with at least one store listing, derived so it never goes stale.
  static int get appsOnStores => projects.where((p) => p.isOnStores).length;
}
