import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:portfolio/core/constants/app_constants.dart';
import 'package:portfolio/core/helpers/di.dart';
import 'package:portfolio/core/routes/router_imports.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'my_app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final themeMode = await setupApp();

  SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      systemNavigationBarColor: Colors.transparent,
      statusBarColor: Colors.transparent,
    ),
  );

  runApp(MyApp(initialTheme: themeMode));
}

/// Registers the shared core. Tests call this before pumping [MyApp].
Future<AdaptiveThemeMode> setupApp() async {
  await getIt.reset();
  getIt.registerSingleton(AppRouter());
  await configureDependencies();

  final preferences = await SharedPreferences.getInstance();
  return switch (preferences.getString(ApplicationConstants.keyTheme)) {
    'light' => AdaptiveThemeMode.light,
    'dark' => AdaptiveThemeMode.dark,
    _ => AdaptiveThemeMode.system,
  };
}
