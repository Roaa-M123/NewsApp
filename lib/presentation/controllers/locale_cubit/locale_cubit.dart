import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/base_repository/auth_base_repository/auth_base_repository.dart';
import '../../../domain/base_repository/settings_base_repository/settings_base_repository.dart';

/// Holds the app language ("en" or "ar"). The choice is saved per account.

class LocaleCubit extends Cubit<Locale> {
  LocaleCubit(this._auth, this._settings)
      : super(_startLocale(_auth.currentUserId, _settings)) {

    _sub = _auth.userIdChanges.listen((_) => load());
  }

  final AuthBaseRepository _auth;
  final SettingsBaseRepository _settings;
  late final StreamSubscription<String?> _sub;

  static Locale _localeFor(String? uid, SettingsBaseRepository settings) =>
      Locale(settings.languageCode(uid));


  static Locale _startLocale(String? uid, SettingsBaseRepository settings) =>
      uid != null
          ? _localeFor(uid, settings)
          : Locale(settings.lastLanguageCode);


  void load() {
    final uid = _auth.currentUserId;
    if (uid == null) return;
    final locale = _localeFor(uid, _settings);
    emit(locale);
    _settings.setLastLanguageCode(locale.languageCode);
  }

  Future<void> toggleLanguage() async {
    final uid = _auth.currentUserId;
    final next = state.languageCode == 'en' ? 'ar' : 'en';
    emit(Locale(next));
    await _settings.setLastLanguageCode(next);
    if (uid != null) await _settings.setLanguageCode(uid, next);
  }

  @override
  Future<void> close() {
    _sub.cancel();
    return super.close();
  }
}