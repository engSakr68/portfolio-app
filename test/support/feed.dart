import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

/// The copy that ships with the app, without images so tests stay offline.
Map<String, dynamic> builtInFeed() {
  final feed =
      jsonDecode(File('assets/data/portfolio.json').readAsStringSync())
          as Map<String, dynamic>;

  (feed['profile'] as Map<String, dynamic>)['photo_url'] = null;

  for (final app in feed['apps'] as List<dynamic>) {
    (app as Map<String, dynamic>)
      ..['icon_url'] = null
      ..['screenshot_urls'] = <String>[];
  }

  for (final job in feed['experience'] as List<dynamic>) {
    (job as Map<String, dynamic>)['logo_url'] = null;
  }

  return feed;
}

/// A website that answers every request with [feed].
http.Client websiteWith(Map<String, dynamic> feed) => MockClient(
  (_) async => http.Response.bytes(utf8.encode(jsonEncode(feed)), 200),
);

/// A website that can't be reached.
http.Client get offlineWebsite =>
    MockClient((_) async => throw http.ClientException('No connection'));
