import 'package:flutter/material.dart';

import 'app_colors.dart';

abstract final class AppTheme {
  static const _body = 'Instrument Sans';
  static const _display = 'Bricolage Grotesque';
  static const _arabic = ['Alexandria'];

  static final light = _build(AppColors.light, Brightness.light);
  static final dark = _build(AppColors.dark, Brightness.dark);

  static ThemeData _build(AppColors colors, Brightness brightness) {
    final scheme =
        ColorScheme.fromSeed(
          seedColor: colors.accent,
          brightness: brightness,
        ).copyWith(
          primary: colors.accent,
          onPrimary: Colors.white,
          surface: colors.canvas,
          onSurface: colors.ink,
          onSurfaceVariant: colors.muted,
          outline: colors.line,
          outlineVariant: colors.line,
        );

    TextStyle display(double size, double height, double spacing) => TextStyle(
      fontFamily: _display,
      fontFamilyFallback: _arabic,
      fontWeight: size > 40 ? FontWeight.w700 : FontWeight.w600,
      fontSize: size,
      height: height,
      letterSpacing: spacing,
      color: colors.ink,
    );

    TextStyle body(
      double size,
      double height,
      FontWeight weight,
      Color color,
    ) => TextStyle(
      fontFamily: _body,
      fontFamilyFallback: _arabic,
      fontWeight: weight,
      fontSize: size,
      height: height,
      letterSpacing: 0,
      color: color,
    );

    final buttonText = body(16, 1.2, FontWeight.w600, colors.ink);
    final buttonShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(14),
    );

    return ThemeData(
      colorScheme: scheme,
      scaffoldBackgroundColor: colors.canvas,
      fontFamily: _body,
      fontFamilyFallback: _arabic,
      extensions: [colors],
      textTheme: TextTheme(
        displayLarge: display(58, 0.95, -2.6),
        headlineMedium: display(30, 1.1, -0.9),
        headlineSmall: display(24, 1.15, -0.5),
        titleLarge: display(20, 1.2, -0.3),
        titleMedium: body(17, 1.3, FontWeight.w600, colors.ink),
        bodyLarge: body(17, 1.55, FontWeight.w400, colors.muted),
        bodyMedium: body(15, 1.5, FontWeight.w400, colors.muted),
        labelLarge: buttonText,
        labelMedium: body(13, 1.3, FontWeight.w500, colors.muted),
        labelSmall: body(12, 1.3, FontWeight.w500, colors.muted),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: colors.canvas,
        surfaceTintColor: Colors.transparent,
        foregroundColor: colors.ink,
        centerTitle: false,
        titleTextStyle: body(17, 1.2, FontWeight.w600, colors.ink),
        shape: Border(bottom: BorderSide(color: colors.line)),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: colors.surface,
        surfaceTintColor: Colors.transparent,
        indicatorColor: colors.accentSoft,
        labelTextStyle: WidgetStateProperty.resolveWith(
          (states) => body(
            12,
            1.3,
            FontWeight.w600,
            states.contains(WidgetState.selected)
                ? colors.accentText
                : colors.subtle,
          ),
        ),
        iconTheme: WidgetStateProperty.resolveWith(
          (states) => IconThemeData(
            color: states.contains(WidgetState.selected)
                ? colors.accentText
                : colors.subtle,
          ),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: colors.accent,
          foregroundColor: Colors.white,
          textStyle: buttonText,
          shape: buttonShape,
          minimumSize: const Size(48, 50),
          padding: const EdgeInsets.symmetric(horizontal: 20),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          backgroundColor: colors.surface,
          foregroundColor: colors.ink,
          side: BorderSide(color: colors.line),
          textStyle: buttonText,
          shape: buttonShape,
          minimumSize: const Size(48, 50),
          padding: const EdgeInsets.symmetric(horizontal: 18),
        ),
      ),
      snackBarTheme: const SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
