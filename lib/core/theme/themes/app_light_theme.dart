import 'package:flutter/material.dart';
import 'package:portfolio/core/theme/colors/app_light_colors.dart';
import 'package:portfolio/core/theme/themes/app_theme.dart';

class AppLightTheme extends AppTheme {
  @override
  ThemeData get theme =>
      AppTheme.build(AppLightColors.colors, Brightness.light);
}
