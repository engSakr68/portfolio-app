import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:portfolio/core/constants/app_constants.dart';
import 'package:portfolio/core/helpers/di.dart';
import 'package:portfolio/features/portfolio/domain/repositories/portfolio_repository.dart';
import 'package:portfolio/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../support/feed.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Future<PortfolioRepository> repository(
    Dio website, {
    Map<String, Object> saved = const {},
  }) async {
    SharedPreferences.setMockInitialValues(saved);
    await setupApp();
    if (getIt.isRegistered<Dio>()) {
      await getIt.unregister<Dio>();
    }
    getIt.registerSingleton<Dio>(website);

    return getIt<PortfolioRepository>();
  }

  test('the first start uses the copy that ships with the app', () async {
    final result = await (await repository(offlineWebsite)).getPortfolio(false);

    expect(result.data?.profile.name, 'Mohamed Saber');
    expect(result.data?.apps, isNotEmpty);
    expect(result.data?.experience, isNotEmpty);
  });

  test('a downloaded copy is kept for the next start', () async {
    final feed = builtInFeed();
    (feed['profile'] as Map<String, dynamic>)['summary'] = 'Edited: ‘سكن’';
    final portfolios = await repository(websiteWith(feed));

    final latest = await portfolios.getPortfolio(true);
    final saved = await portfolios.getPortfolio(false);

    expect(latest.data?.profile.summary, 'Edited: ‘سكن’');
    expect(saved.data?.profile.summary, 'Edited: ‘سكن’');
  });

  test('an unreadable saved copy falls back to the one in the app', () async {
    final portfolios = await repository(
      offlineWebsite,
      saved: {ApplicationConstants.keyPortfolio: '{"version": 1}'},
    );

    final saved = await portfolios.getPortfolio(false);
    expect(saved.data?.profile.name, 'Mohamed Saber');
  });

  final badAnswers = {
    'an error page': (404, 'Not found'),
    'a page that is not JSON': (200, '<html></html>'),
    'a newer version of the feed': (200, '{"version": 2}'),
  };

  for (final MapEntry(key: name, value: answer) in badAnswers.entries) {
    test('$name is refused and not saved', () async {
      final portfolios = await repository(
        websiteAnswering(answer.$1, answer.$2),
      );

      final result = await portfolios.getPortfolio(true);
      expect(result.isError, isTrue);
      expect(
        (await SharedPreferences.getInstance()).containsKey(
          ApplicationConstants.keyPortfolio,
        ),
        isFalse,
      );
    });
  }

  test('a downloaded copy is stored as JSON', () async {
    final feed = builtInFeed();
    final portfolios = await repository(websiteWith(feed));

    await portfolios.getPortfolio(true);
    final stored = (await SharedPreferences.getInstance()).getString(
      ApplicationConstants.keyPortfolio,
    );

    expect(jsonDecode(stored!) as Map<String, dynamic>, contains('profile'));
  });
}
