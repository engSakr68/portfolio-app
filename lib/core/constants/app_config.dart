/// Site and feed addresses for the current environment.
///
/// Point the app at a local copy of the site with
/// `--dart-define=SITE_URL=http://10.0.2.2:8000`, or with
/// `--dart-define-from-file=.run/json/dev.json`.
class AppConfig {
  AppConfig._();

  static AppConfig instance = AppConfig._();

  static const _siteUrl = String.fromEnvironment('SITE_URL');
  static const _appBaseUrl = String.fromEnvironment('APP_BASE_URL');

  String get defaultLanguage => 'en';

  String get siteUrl {
    if (_siteUrl.isNotEmpty) {
      return _siteUrl;
    }

    if (_appBaseUrl.isNotEmpty) {
      return _appBaseUrl.startsWith('http')
          ? _appBaseUrl
          : 'https://$_appBaseUrl';
    }

    return 'https://portfolio-six-alpha-9vl8cd40tg.vercel.app';
  }

  String get feedUrl => '$siteUrl/portfolio.json';

  String get baseAPIUrl => siteUrl;

  static const _repository = 'engSakr68/portfolio-app';

  static const sourceCodeUrl = 'https://github.com/$_repository';

  static const latestReleaseUrl =
      'https://api.github.com/repos/$_repository/releases/latest';

  /// Every release carries the app under this name. The website links to it too.
  static const androidFileName = 'mohamed-saber-portfolio.apk';

  static const androidDownloadUrl =
      '$sourceCodeUrl/releases/latest/download/$androidFileName';
}
