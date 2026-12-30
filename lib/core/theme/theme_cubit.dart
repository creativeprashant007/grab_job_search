import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  ThemeCubit(this.preferences) : super(ThemeMode.values.firstWhere(
    (mode) => mode.name == preferences.getString(_key), orElse: () => ThemeMode.system));
  final SharedPreferences preferences;
  static const _key = 'grabjob.theme_mode';
  Future<void> change(ThemeMode mode) async {
    emit(mode);
    await preferences.setString(_key, mode.name);
  }
}
