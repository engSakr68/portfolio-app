import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:portfolio/core/helpers/di.dart';
import 'package:portfolio/features/app_update/domain/repositories/app_update_repository.dart';
import 'package:portfolio/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../support/feed.dart';
import '../support/releases.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() => SharedPreferences.setMockInitialValues({}));

  Future<AppUpdateRepository> repository(
    Dio gitHub, {
    String installed = '1.2.0',
  }) async {
    installVersion(installed);
    await setupApp();
    getIt.registerSingleton<Dio>(gitHub);

    return getIt<AppUpdateRepository>();
  }

  for (final (installed, latest) in [
    ('1.2.0', '1.2.1'),
    ('1.2.9', '1.3.0'),
    ('1.9.0', '1.10.0'),
    ('1.9.9', '2.0.0'),
  ]) {
    test('$latest is offered to $installed', () async {
      final updates = await repository(
        gitHubWith(releaseOf(latest)),
        installed: installed,
      );

      final update = (await updates.getUpdate()).data;

      expect(update?.version, latest);
      expect(update?.installedVersion, installed);
    });
  }

  for (final (installed, latest) in [
    ('1.2.0', '1.2.0'),
    ('1.3.0', '1.2.9'),
    ('1.10.0', '1.9.0'),
    ('2.0.0', '1.9.9'),
    ('1.2.0', 'nightly'),
  ]) {
    test('$latest is not offered to $installed', () async {
      final updates = await repository(
        gitHubWith(releaseOf(latest)),
        installed: installed,
      );

      final result = await updates.getUpdate();

      expect(result.isSuccess, isTrue);
      expect(result.data, isNull);
    });
  }

  test('a release without the Android file is not offered', () async {
    final updates = await repository(
      gitHubWith(releaseOf('1.3.0', file: 'notes.txt')),
    );

    final result = await updates.getUpdate();

    expect(result.isSuccess, isTrue);
    expect(result.data, isNull);
  });

  test('a dismissed version stays quiet until the next one', () async {
    final updates = await repository(gitHubWith(releaseOf('1.3.0')));
    await updates.dismiss((await updates.getUpdate()).data!);

    expect((await updates.getUpdate()).data, isNull);

    final later = await repository(gitHubWith(releaseOf('1.4.0')));
    expect((await later.getUpdate()).data?.version, '1.4.0');
  });

  final badAnswers = {
    'no connection': offlineWebsite,
    'the hourly limit': websiteAnswering(403, '{"message": "rate limit"}'),
    'no release yet': websiteAnswering(404, '{"message": "Not Found"}'),
    'an unexpected answer': websiteAnswering(200, '{"tag_name": null}'),
    'an empty answer': websiteAnswering(200, ''),
  };

  for (final MapEntry(key: reason, value: gitHub) in badAnswers.entries) {
    test('nothing is offered after $reason', () async {
      final updates = await repository(gitHub);

      expect((await updates.getUpdate()).data, isNull);
    });
  }

  test('iPhones are not offered the Android file', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    final updates = await repository(gitHubWith(releaseOf('1.3.0')));

    final result = await updates.getUpdate();

    expect(result.isSuccess, isTrue);
    expect(result.data, isNull);
  });
}
