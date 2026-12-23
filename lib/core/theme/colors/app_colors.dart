import 'package:flutter/material.dart';

/// The website's colour tokens, in their light and dark values.
@immutable
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.canvas,
    required this.surface,
    required this.surfaceMuted,
    required this.ink,
    required this.muted,
    required this.subtle,
    required this.line,
    required this.accent,
    required this.accentText,
    required this.accentSoft,
  });

  static const light = AppColors(
    canvas: Color(0xFFF5F7FB),
    surface: Color(0xFFFFFFFF),
    surfaceMuted: Color(0xFFEEF2F8),
    ink: Color(0xFF0A1222),
    muted: Color(0xFF475268),
    subtle: Color(0xFF5F6A82),
    line: Color(0xFFE1E6EF),
    accent: Color(0xFF2456E6),
    accentText: Color(0xFF1F4FD6),
    accentSoft: Color(0xFFE8EEFE),
  );

  static const dark = AppColors(
    canvas: Color(0xFF070B16),
    surface: Color(0xFF0D1424),
    surfaceMuted: Color(0xFF0B1120),
    ink: Color(0xFFE8EEF9),
    muted: Color(0xFFA2ADC3),
    subtle: Color(0xFF8692AB),
    line: Color(0xFF1B2539),
    accent: Color(0xFF3767F0),
    accentText: Color(0xFF8EB1FF),
    accentSoft: Color(0xFF111D3D),
  );

  static const available = Color(0xFF10B981);

  final Color canvas;
  final Color surface;
  final Color surfaceMuted;
  final Color ink;
  final Color muted;
  final Color subtle;
  final Color line;
  final Color accent;
  final Color accentText;
  final Color accentSoft;

  @override
  AppColors copyWith() => this;

  @override
  AppColors lerp(AppColors? other, double t) {
    if (other == null) {
      return this;
    }

    Color mix(Color from, Color to) => Color.lerp(from, to, t)!;

    return AppColors(
      canvas: mix(canvas, other.canvas),
      surface: mix(surface, other.surface),
      surfaceMuted: mix(surfaceMuted, other.surfaceMuted),
      ink: mix(ink, other.ink),
      muted: mix(muted, other.muted),
      subtle: mix(subtle, other.subtle),
      line: mix(line, other.line),
      accent: mix(accent, other.accent),
      accentText: mix(accentText, other.accentText),
      accentSoft: mix(accentSoft, other.accentSoft),
    );
  }
}

extension AppColorsContext on BuildContext {
  AppColors get colors => Theme.of(this).extension<AppColors>()!;
}
