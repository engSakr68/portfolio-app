import 'package:portfolio/core/constants/app_config.dart';

/// The latest version published on GitHub.
class AppRelease {
  const AppRelease({required this.version, required this.hasAndroidDownload});

  factory AppRelease.fromJson(Map<String, dynamic> json) => AppRelease(
    version: (json['tag_name'] as String).replaceFirst(RegExp('^v'), ''),
    hasAndroidDownload: (json['assets'] as List<dynamic>)
        .cast<Map<String, dynamic>>()
        .any((asset) => asset['name'] == AppConfig.androidFileName),
  );

  final String version;

  /// Whether the file behind [AppConfig.androidDownloadUrl] is there.
  final bool hasAndroidDownload;
}
