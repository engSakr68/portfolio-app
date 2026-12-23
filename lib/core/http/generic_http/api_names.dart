import 'package:portfolio/core/constants/app_config.dart';

class ApiNames {
  static String get baseUrl => AppConfig.instance.siteUrl;

  static String get portfolio => AppConfig.instance.feedUrl;

  static String get latestRelease => AppConfig.latestReleaseUrl;
}
