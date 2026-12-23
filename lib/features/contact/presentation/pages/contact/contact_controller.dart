part of 'contact_imports.dart';

class ContactController {
  ContactController(this.portfolio);

  static const whatsApp = Color(0xFF25D366);
  static const telegram = Color(0xFF2AABEE);
  static const linkedIn = Color(0xFF0A66C2);

  Portfolio portfolio;

  void update(Portfolio portfolio) {
    this.portfolio = portfolio;
  }

  Future<void> open(BuildContext context, String link) {
    return openLink(context, link);
  }

  ThemeMode themeMode(AdaptiveThemeMode mode) => switch (mode) {
    AdaptiveThemeMode.light => ThemeMode.light,
    AdaptiveThemeMode.dark => ThemeMode.dark,
    AdaptiveThemeMode.system => ThemeMode.system,
  };

  Future<void> useTheme(BuildContext context, ThemeMode mode) async {
    final adaptive = AdaptiveTheme.of(context);
    switch (mode) {
      case ThemeMode.light:
        adaptive.setLight();
      case ThemeMode.dark:
        adaptive.setDark();
      case ThemeMode.system:
        adaptive.setSystem();
    }

    context.read<DeviceCubit>().updateThemeMode(switch (mode) {
      ThemeMode.light => AdaptiveThemeMode.light,
      ThemeMode.dark => AdaptiveThemeMode.dark,
      ThemeMode.system => AdaptiveThemeMode.system,
    });
    await getIt<SharedPrefService>().saveString(
      ApplicationConstants.keyTheme,
      mode.name,
    );
  }
}
