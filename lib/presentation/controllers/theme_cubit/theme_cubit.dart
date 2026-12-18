import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/base_repository/auth_base_repository/auth_base_repository.dart';
import '../../../domain/base_repository/settings_base_repository/settings_base_repository.dart';


class ThemeCubit extends Cubit<ThemeMode> {
  ThemeCubit(this._auth, this._settings)
      : super(_startMode(_auth.currentUserId, _settings)) {
    _sub = _auth.userIdChanges.listen((_) => load());
  }

  final AuthBaseRepository _auth;
  final SettingsBaseRepository _settings;
  late final StreamSubscription<String?> _sub;

  static ThemeMode _modeFor(String? uid, SettingsBaseRepository settings) =>
      settings.isDarkTheme(uid) ? ThemeMode.dark : ThemeMode.light;


  static ThemeMode _startMode(String? uid, SettingsBaseRepository settings) {
    if (uid != null) return _modeFor(uid, settings);
    return settings.lastDarkTheme ? ThemeMode.dark : ThemeMode.light;
  }


  void load() {
    final uid = _auth.currentUserId;
    if (uid == null) return;
    final mode = _modeFor(uid, _settings);
    emit(mode);
    _settings.setLastDarkTheme(mode == ThemeMode.dark);
  }

  Future<void> toggleTheme() async {
    final uid = _auth.currentUserId;
    final isDark = state == ThemeMode.dark;
    emit(isDark ? ThemeMode.light : ThemeMode.dark);
    await _settings.setLastDarkTheme(!isDark);
    if (uid != null) await _settings.setDarkTheme(uid, !isDark);
  }

  @override
  Future<void> close() {
    _sub.cancel();
    return super.close();
  }
}