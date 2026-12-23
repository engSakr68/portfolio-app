import 'package:flutter/material.dart';
import 'package:portfolio/core/theme/colors/app_dark_colors.dart';
import 'package:portfolio/core/theme/themes/app_theme.dart';

class AppDarkTheme extends AppTheme {
  @override
  ThemeData get theme => AppTheme.build(AppDarkColors.colors, Brightness.dark);
}
