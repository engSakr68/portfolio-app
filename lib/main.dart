import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app.dart';
import 'data/portfolio_repository.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final preferences = await SharedPreferences.getInstance();

  runApp(
    PortfolioApp(
      repository: PortfolioRepository(preferences: preferences),
      preferences: preferences,
    ),
  );
}
