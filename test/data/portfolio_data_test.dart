import 'dart:io';

import 'package:ahmed_abdelfattah/core/constants/app_assets.dart';
import 'package:ahmed_abdelfattah/core/constants/app_strings.dart';
import 'package:ahmed_abdelfattah/data/portfolio_data.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('experience', () {
    test('starts with Tuba', () {
      expect(PortfolioData.experience.first.company, 'Tuba');
    });

    test('lists Kitch without dates', () {
      final kitch = PortfolioData.experience.singleWhere(
        (role) => role.company == 'Kitch',
      );
      expect(kitch.period, isNull);
      expect(kitch.isCurrent, isFalse);
      expect(kitch.highlights.join(), isNot(contains('Present')));
    });

    test('never uses a seniority title', () {
      for (final role in PortfolioData.experience) {
        expect(role.role.toLowerCase(), isNot(contains('mid-level')));
      }
    });

    test('names all three Tuba apps', () {
      final tuba = PortfolioData.experience.first;
      expect(
        tuba.highlights.first,
        allOf(
          contains('My Tuba'),
          contains('Tuba Business'),
          contains('TubaPay'),
        ),
      );
    });

    test('lists volunteering roles once each', () {
      final companies = [
        for (final role in PortfolioData.volunteering) role.company,
      ];
      expect(companies, isNotEmpty);
      expect(companies.toSet(), hasLength(companies.length));
    });
  });

  group('projects', () {
    const projects = PortfolioData.projects;

    test('have unique names', () {
      final names = [for (final p in projects) p.name];
      expect(names.toSet(), hasLength(names.length));
    });

    test('put exactly three featured apps first', () {
      final featured = projects.where((p) => p.isFeatured).toList();
      expect(featured, hasLength(3));
      expect(projects.take(3), featured);
    });

    test('each link somewhere, over https only', () {
      for (final project in projects) {
        final links = [
          ?project.appStoreUrl,
          ?project.playStoreUrl,
          ?project.webUrl,
        ];
        expect(links, isNotEmpty, reason: '${project.name} has no link');
        for (final link in links) {
          expect(Uri.tryParse(link)?.scheme, 'https', reason: link);
        }
      }
    });

    test('point store links at the right store', () {
      for (final project in projects) {
        if (project.appStoreUrl case final url?) {
          expect(Uri.parse(url).host, 'apps.apple.com', reason: project.name);
        }
        if (project.playStoreUrl case final url?) {
          expect(Uri.parse(url).host, 'play.google.com', reason: project.name);
        }
      }
    });

    test('give apps in development a preview link', () {
      for (final project in projects.where((p) => p.isInDevelopment)) {
        expect(project.webUrl, isNotNull, reason: project.name);
      }
    });

    test('show the Kitch user count, and only the current one', () {
      final kitch = projects.singleWhere((p) => p.name == 'Kitch');
      expect(kitch.metric, '30,000+ active users');
      expect(AppStrings.summary, contains('30,000+'));
      expect(AppStrings.summary, isNot(contains('25,000+')));
    });

    test('no longer include Better Hive', () {
      expect(projects.map((p) => p.name), isNot(contains('Better Hive')));
    });
  });

  test('every skill group lists distinct skills', () {
    for (final group in PortfolioData.skills) {
      expect(group.skills, isNotEmpty, reason: group.name);
      expect(group.skills.toSet(), hasLength(group.skills.length));
    }
  });

  group('files', () {
    test('every image the app shows exists', () {
      final images = [
        AppAssets.heroPhoto,
        AppAssets.aboutPhoto,
        for (final project in PortfolioData.projects) project.cover,
      ];
      for (final path in images) {
        expect(File(path).existsSync(), isTrue, reason: path);
      }
    });

    test('the CV is deployed with the site', () {
      expect(File('web/${AppAssets.cvFile}').existsSync(), isTrue);
    });
  });
}
