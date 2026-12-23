import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:package_info_plus/package_info_plus.dart';

import 'feed.dart';

void installVersion(String version) => PackageInfo.setMockInitialValues(
  appName: 'Mohamed Saber',
  packageName: 'com.mohamedsaber.portfolio',
  version: version,
  buildNumber: '1',
  buildSignature: '',
);

/// GitHub's answer for the latest release, with the fields the app reads.
Map<String, dynamic> releaseOf(
  String version, {
  String file = 'mohamed-saber-portfolio.apk',
}) => {
  'tag_name': 'v$version',
  'assets': [
    {'name': file},
  ],
};

/// GitHub with [release] as its latest one. The website can't be reached.
Dio gitHubWith(Map<String, dynamic> release) => dioAnswering((options) async {
  if (options.uri.toString() !=
      'https://api.github.com/repos/engSakr68/portfolio-app/releases/latest') {
    throw DioException.connectionError(
      requestOptions: options,
      reason: 'No connection',
    );
  }

  return ResponseBody.fromString(
    jsonEncode(release),
    200,
    headers: {
      Headers.contentTypeHeader: [Headers.jsonContentType],
    },
  );
});
