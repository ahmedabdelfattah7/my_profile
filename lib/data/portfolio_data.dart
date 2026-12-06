import 'package:ahmed_abdelfattah/core/constants/app_assets.dart';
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
        r'Developed three core production mobile apps — My Tuba, Tuba Business and TubaPay — that served as the technical foundation for the company securing $8M in funding.',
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

  /// Every app, featured ones first.
  static const List<ProjectModel> projects = [
    ProjectModel(
      name: 'My Tuba',
      description:
          'Real-time healthcare and insurance management platform for individual users.',
      cover: AppAssets.myTubaCover,
      isFeatured: true,
      appStoreUrl: 'https://apps.apple.com/eg/app/my-tuba/id6748878350',
      playStoreUrl:
          'https://play.google.com/store/apps/details?id=com.tuba.health',
    ),
    ProjectModel(
      name: 'Kitch',
      description:
          'Recipe discovery, meal planning, and personalized recommendation app. Led the full architecture migration.',
      cover: AppAssets.kitchCover,
      metric: '30,000+ active users',
      isFeatured: true,
      appStoreUrl:
          'https://apps.apple.com/eg/app/kitch-%D9%83%D9%8A%D8%AA%D8%B4/id6743743762',
      playStoreUrl:
          'https://play.google.com/store/apps/details?id=com.app.kitch',
    ),
    ProjectModel(
      name: 'Follow Metric',
      description:
          'Multi-biometric staff attendance tracking with business intelligence dashboard.',
      cover: AppAssets.followMetricCover,
      isFeatured: true,
      appStoreUrl: 'https://apps.apple.com/eg/app/follow-metric/id6443722580',
      playStoreUrl:
          'https://play.google.com/store/apps/details?id=com.NEN.FolowMetric',
    ),
    ProjectModel(
      name: 'Tuba Business',
      description:
          'B2B platform enabling enterprises to manage employee healthcare benefits.',
      cover: AppAssets.tubaBusinessCover,
      appStoreUrl:
          'https://apps.apple.com/eg/app/tuba-business-%D8%B7%D9%88%D8%A8%D9%8A-%D9%84%D9%84%D8%B4%D8%B1%D9%83%D8%A7%D8%AA/id6755146712',
      playStoreUrl:
          'https://play.google.com/store/apps/details?id=com.tuba.health.company',
    ),
    ProjectModel(
      name: 'TubaPay',
      description:
          'Healthcare payments app in Riyadh: discover providers, compare discounts, pay through SMS payment links, and track orders, refunds and savings.',
      cover: AppAssets.tubaPayCover,
      appStoreUrl: 'https://apps.apple.com/eg/app/tubapay/id6829787364',
      playStoreUrl:
          'https://play.google.com/store/apps/details?id=com.tuba.pay.company',
    ),
    ProjectModel(
      name: 'Masar',
      description:
          'Job search and recruitment app connecting job seekers with employers: job discovery with advanced filters, professional profiles, and vacancy posting for employers.',
      cover: AppAssets.masarCover,
      appStoreUrl: 'https://apps.apple.com/eg/app/masari/id6478172238',
    ),
    ProjectModel(
      name: 'Kitch Cooks',
      kind: 'Web app',
      isInDevelopment: true,
      description:
          'Flutter Web admin dashboard built with BLoC and Clean Architecture, with real-time analytics and English/Arabic RTL support.',
      cover: AppAssets.kitchCooksCover,
      webUrl: 'https://kitch-admin-dashboard.vercel.app',
    ),
  ];

  static const List<SkillGroup> skills = [
    SkillGroup(
      name: 'Languages & frameworks',
      skills: ['Dart', 'Flutter SDK', 'Swift', 'SwiftUI'],
    ),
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

  /// Volunteering roles, newest first.
  static const List<ExperienceModel> volunteering = [
    ExperienceModel(
      role: 'Technical Judge',
      company: 'IEEE Victoris 5.0',
      period: '2026',
      highlights: [
        'Returned as a technical judge for the competition, hosted by IEEE Mansoura Student Branch, evaluating AI-powered app projects.',
      ],
    ),
    ExperienceModel(
      role: 'Technical Judge',
      company: 'IEEE Victoris 4.0',
      period: 'Sep 2025',
      highlights: [
        'Selected as a technical judge for a premier international engineering competition; evaluated software architecture, code quality, and business viability across 20+ student projects.',
      ],
    ),
  ];
}
