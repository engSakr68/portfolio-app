import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:injectable/injectable.dart';
import 'package:portfolio/core/constants/app_constants.dart';
import 'package:portfolio/core/errors/format_error.dart';
import 'package:portfolio/core/helpers/shared_pref_service.dart';
import 'package:portfolio/core/http/models/result.dart';
import 'package:portfolio/features/portfolio/data/data_sources/portfolio_local_data_source.dart';

@Injectable(as: PortfolioLocalDataSource)
class ImplPortfolioLocalDataSource extends PortfolioLocalDataSource {
  ImplPortfolioLocalDataSource(this._preferences);

  final SharedPrefService _preferences;

  @override
  Future<MyResult<Map<String, dynamic>>> getPortfolio() async {
    final saved = await _preferences.getString(
      ApplicationConstants.keyPortfolio,
    );

    if (saved != null) {
      final parsed = _parse(saved);
      if (parsed != null) {
        return MyResult.isSuccess(parsed);
      }

      // An older app version may have saved a copy this one can't read.
      await _preferences.removeString(ApplicationConstants.keyPortfolio);
    }

    final builtIn = await rootBundle.loadString(
      ApplicationConstants.builtInPortfolio,
    );
    final parsed = _parse(builtIn);
    if (parsed == null) {
      return MyResult.isError(FormatError());
    }

    return MyResult.isSuccess(parsed);
  }

  @override
  Future<void> savePortfolio(String body) {
    return _preferences.saveString(ApplicationConstants.keyPortfolio, body);
  }

  Map<String, dynamic>? _parse(String body) {
    try {
      final decoded = jsonDecode(body);
      if (decoded is Map<String, dynamic>) {
        return decoded;
      }
      if (decoded is Map) {
        return Map<String, dynamic>.from(decoded);
      }
    } on Object {
      return null;
    }
    return null;
  }
}
