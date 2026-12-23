import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:portfolio/data/portfolio_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../support/feed.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Future<PortfolioRepository> repository(
    http.Client client, {
    Map<String, Object> saved = const {},
  }) async {
    SharedPreferences.setMockInitialValues(saved);

    return PortfolioRepository(
      preferences: await SharedPreferences.getInstance(),
      client: client,
    );
  }

  test('the first start uses the copy that ships with the app', () async {
    final portfolio = await (await repository(offlineWebsite)).loadSaved();

    expect(portfolio.profile.name, 'Mohamed Saber');
    expect(portfolio.apps, isNotEmpty);
    expect(portfolio.experience, isNotEmpty);
  });

  test('a downloaded copy is kept for the next start', () async {
    final feed = builtInFeed();
    (feed['profile'] as Map<String, dynamic>)['summary'] = 'Edited: ‘سكن’';
    final portfolios = await repository(websiteWith(feed));

    final latest = await portfolios.refresh();
    final saved = await portfolios.loadSaved();

    expect(latest.profile.summary, 'Edited: ‘سكن’');
    expect(saved.profile.summary, 'Edited: ‘سكن’');
  });

  test('an unreadable saved copy falls back to the one in the app', () async {
    final portfolios = await repository(
      offlineWebsite,
      saved: {PortfolioRepository.savedKey: '{"version": 1}'},
    );

    expect((await portfolios.loadSaved()).profile.name, 'Mohamed Saber');
  });

  final badAnswers = {
    'an error page': http.Response('Not found', 404),
    'a page that is not JSON': http.Response('<html></html>', 200),
    'a newer version of the feed': http.Response('{"version": 2}', 200),
  };

  for (final MapEntry(key: name, value: response) in badAnswers.entries) {
    test('$name is refused and not saved', () async {
      final portfolios = await repository(MockClient((_) async => response));

      await expectLater(
        portfolios.refresh(),
        throwsA(isA<PortfolioUnavailable>()),
      );
      expect(
        (await SharedPreferences.getInstance()).containsKey(
          PortfolioRepository.savedKey,
        ),
        isFalse,
      );
    });
  }
}
