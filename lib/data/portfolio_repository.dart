import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../config.dart';
import 'portfolio.dart';

/// Thrown when the website can't be reached or sends something unreadable.
class PortfolioUnavailable implements Exception {
  const PortfolioUnavailable(this.cause);

  final Object cause;

  @override
  String toString() => 'PortfolioUnavailable: $cause';
}

/// Loads the portfolio from this phone first, then from the website.
class PortfolioRepository {
  PortfolioRepository({
    required SharedPreferences preferences,
    http.Client? client,
    AssetBundle? bundle,
  }) : _preferences = preferences,
       _client = client ?? http.Client(),
       _bundle = bundle ?? rootBundle;

  static const savedKey = 'portfolio';
  static const _builtInCopy = 'assets/data/portfolio.json';
  static const _timeout = Duration(seconds: 12);

  final SharedPreferences _preferences;
  final http.Client _client;
  final AssetBundle _bundle;

  /// The last copy downloaded, or the one that ships with the app.
  Future<Portfolio> loadSaved() async {
    final saved = _preferences.getString(savedKey);

    if (saved != null) {
      try {
        return _parse(saved);
      } on Object {
        // An older app version may have saved a copy this one can't read.
        await _preferences.remove(savedKey);
      }
    }

    return _parse(await _bundle.loadString(_builtInCopy));
  }

  /// Download the latest copy and keep it for the next start.
  Future<Portfolio> refresh() async {
    try {
      final response = await _client.get(feedUrl).timeout(_timeout);

      if (response.statusCode != 200) {
        throw http.ClientException('Status ${response.statusCode}', feedUrl);
      }

      final body = utf8.decode(response.bodyBytes);
      final portfolio = _parse(body);
      await _preferences.setString(savedKey, body);

      return portfolio;
    } on Object catch (error) {
      throw PortfolioUnavailable(error);
    }
  }

  Portfolio _parse(String body) =>
      Portfolio.fromJson(jsonDecode(body) as Map<String, dynamic>);
}
