import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Follows the phone's theme until the visitor picks one, then remembers it.
class ThemeCubit extends Cubit<ThemeMode> {
  ThemeCubit(this._preferences)
    : super(
        ThemeMode.values.asNameMap()[_preferences.getString(savedKey)] ??
            ThemeMode.system,
      );

  static const savedKey = 'theme';

  final SharedPreferences _preferences;

  Future<void> use(ThemeMode mode) async {
    emit(mode);
    await _preferences.setString(savedKey, mode.name);
  }
}
