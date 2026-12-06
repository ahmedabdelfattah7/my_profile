import 'package:ahmed_abdelfattah/models/project_model.dart';
import 'package:flutter_test/flutter_test.dart';

ProjectModel _project({String? appStore, String? playStore, String? web}) =>
    ProjectModel(
      name: 'App',
      description: 'An app',
      cover: 'cover.webp',
      appStoreUrl: appStore,
      playStoreUrl: playStore,
      webUrl: web,
    );

void main() {
  group('ProjectModel.platforms', () {
    test('lists every store the app is on, in a fixed order', () {
      expect(
        _project(appStore: 'a', playStore: 'p').platforms,
        'iOS · Android',
      );
      expect(
        _project(appStore: 'a', playStore: 'p', web: 'w').platforms,
        'iOS · Android · Web',
      );
    });

    test('names a single platform on its own', () {
      expect(_project(playStore: 'p').platforms, 'Android');
      expect(_project(web: 'w').platforms, 'Web');
    });

    test('is empty without links', () {
      expect(_project().platforms, isEmpty);
    });
  });
}
