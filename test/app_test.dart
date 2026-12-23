import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';
import 'package:portfolio/core/constants/app_constants.dart';
import 'package:portfolio/core/helpers/di.dart';
import 'package:portfolio/main.dart';
import 'package:portfolio/my_app.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';
import 'package:url_launcher_platform_interface/url_launcher_platform_interface.dart';

import 'support/feed.dart';
import 'support/releases.dart';

class _FakeLauncher extends Fake
    with MockPlatformInterfaceMixin
    implements UrlLauncherPlatform {
  final opened = <String>[];

  @override
  Future<bool> launchUrl(String url, LaunchOptions options) async {
    opened.add(url);

    return true;
  }
}

void main() {
  late _FakeLauncher launcher;

  WidgetController.hitTestWarningShouldBeFatal = true;

  setUp(() => UrlLauncherPlatform.instance = launcher = _FakeLauncher());

  Future<void> start(
    WidgetTester tester, {
    Map<String, dynamic>? saved,
    Dio? website,
    Map<String, Object> preferences = const {},
    Size size = const Size(390, 844),
    double textScale = 1,
  }) async {
    tester.view
      ..physicalSize = size
      ..devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = textScale;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearAllTestValues);

    SharedPreferences.setMockInitialValues({
      ApplicationConstants.keyPortfolio: jsonEncode(saved ?? builtInFeed()),
      ...preferences,
    });
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
    installVersion('1.2.0');
    final theme = await setupApp();
    getIt.registerSingleton<Dio>(website ?? offlineWebsite);

    await tester.pumpWidget(MyApp(initialTheme: theme));
    await tester.pumpAndSettle();
  }

  Future<void> tapVisible(WidgetTester tester, Finder finder) async {
    await tester.scrollUntilVisible(
      finder,
      200,
      scrollable: find.byType(Scrollable).hitTestable().first,
    );
    await tester.ensureVisible(finder);
    await tester.pumpAndSettle();
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  Future<void> openTab(WidgetTester tester, String label) async {
    await tester.tap(
      find.descendant(
        of: find.byType(NavigationBar),
        matching: find.text(label),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('the saved copy is replaced by the latest one', (tester) async {
    final latest = builtInFeed();
    (latest['profile'] as Map<String, dynamic>)['title'] =
        'Edited on the website';

    await start(tester, website: websiteWith(latest));

    expect(find.text('Edited on the website'), findsOneWidget);
  });

  testWidgets('an app opens with its store links', (tester) async {
    await start(tester);

    await tapVisible(tester, find.text('See my apps'));
    await tapVisible(tester, find.text('Sakan'));
    await tester.tap(find.text('Google Play'));

    expect(launcher.opened, [
      'https://play.google.com/store/apps/details?id=co.sakan.android',
    ]);
  });

  testWidgets('the CV button follows the website', (tester) async {
    await start(tester, saved: builtInFeed()..['cv_url'] = null);
    expect(find.text('Download CV'), findsNothing);

    await tester.pumpWidget(const SizedBox());
    await start(
      tester,
      saved: builtInFeed()..['cv_url'] = 'https://portfolio.test/cv',
    );
    await tapVisible(tester, find.text('Download CV'));

    expect(launcher.opened, ['https://portfolio.test/cv']);
  });

  testWidgets('contact rows open the matching app', (tester) async {
    final feed = builtInFeed();
    (feed['profile'] as Map<String, dynamic>)
      ..['phone'] = '+20 100 000 0000'
      ..['email'] = 'hello@portfolio.test';
    await start(tester, saved: feed);
    await openTab(tester, 'Contact');

    for (final label in ['Call', 'WhatsApp', 'Telegram', 'Email']) {
      await tapVisible(tester, find.text(label));
    }

    expect(launcher.opened, [
      'tel:+201000000000',
      'https://wa.me/201000000000',
      'https://t.me/+201000000000',
      'mailto:hello@portfolio.test',
    ]);
  });

  testWidgets('the chosen theme is remembered', (tester) async {
    await start(tester);
    await openTab(tester, 'Contact');
    await tapVisible(tester, find.text('Dark'));

    final page = tester.element(find.text('Dark'));
    expect(Theme.of(page).brightness, Brightness.dark);

    final preferences = await SharedPreferences.getInstance();
    expect(preferences.getString(ApplicationConstants.keyTheme), 'dark');
  });

  testWidgets('pulling down while offline keeps the content', (tester) async {
    await start(tester);

    await tester.fling(find.byType(ListView).first, const Offset(0, 400), 1000);
    await tester.pumpAndSettle();

    expect(
      find.text('Couldn’t reach the website. Showing the saved copy.'),
      findsOneWidget,
    );
    expect(find.text('Senior Full-Stack Developer / AI-Powered'), findsOne);
  });

  testWidgets('a newer version is offered on every page', (tester) async {
    await start(tester, website: gitHubWith(releaseOf('1.3.0')));

    for (final tab in ['About', 'Apps', 'Experience', 'Contact']) {
      await openTab(tester, tab);
      expect(find.text('Version 1.3.0 is out').hitTestable(), findsOne);
      expect(find.text('You have 1.2.0').hitTestable(), findsOne);
    }

    await tester.tap(find.text('Download'));

    expect(launcher.opened, [
      'https://github.com/engSakr68/portfolio-app/releases/latest/download/mohamed-saber-portfolio.apk',
    ]);
  });

  testWidgets('a dismissed update stays away', (tester) async {
    await start(tester, website: gitHubWith(releaseOf('1.3.0')));

    await tester.tap(find.byTooltip('Dismiss'));
    await tester.pumpAndSettle();
    expect(find.text('Version 1.3.0 is out'), findsNothing);

    final preferences = await SharedPreferences.getInstance();
    final dismissed = preferences.getString(
      ApplicationConstants.keyDismissedUpdate,
    );
    await tester.pumpWidget(const SizedBox());
    await start(
      tester,
      website: gitHubWith(releaseOf('1.3.0')),
      preferences: {ApplicationConstants.keyDismissedUpdate: dismissed!},
    );

    expect(find.text('Version 1.3.0 is out'), findsNothing);
  });

  testWidgets('nothing is said when the app is up to date', (tester) async {
    await start(tester, website: gitHubWith(releaseOf('1.2.0')));

    expect(find.text('Download'), findsNothing);
  });

  testWidgets('every page fits a small phone with large text', (tester) async {
    await start(
      tester,
      website: gitHubWith(releaseOf('1.3.0')),
      size: const Size(320, 640),
      textScale: 1.6,
    );
    expect(find.text('Version 1.3.0 is out'), findsOne);

    for (final tab in ['About', 'Apps', 'Experience', 'Contact']) {
      await openTab(tester, tab);
      final list = find.byType(ListView).hitTestable().first;

      for (var i = 0; i < 12; i++) {
        await tester.drag(list, const Offset(0, -500));
        await tester.pumpAndSettle();
      }

      expect(tester.takeException(), isNull, reason: tab);
    }
  });
}
