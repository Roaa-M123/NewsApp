import '../../../core/cache_helper.dart';
import '../../../domain/base_repository/settings_base_repository/settings_base_repository.dart';

class SettingsRepository implements SettingsBaseRepository {
  const SettingsRepository();

  @override
  bool get hasSeenOnBoarding => CacheHelper.hasSeenOnBoarding;

  @override
  Future<void> setOnBoardingSeen() => CacheHelper.setOnBoardingSeen();

  @override
  String? get rememberedEmail => CacheHelper.rememberedEmail;

  @override
  Future<void> setRememberedEmail(String? email) =>
      CacheHelper.setRememberedEmail(email);

  @override
  bool isDarkTheme(String? uid) => CacheHelper.isDarkTheme(uid);

  @override
  Future<void> setDarkTheme(String uid, bool value) =>
      CacheHelper.setDarkTheme(uid, value);

  @override
  bool get lastDarkTheme => CacheHelper.lastDarkTheme;

  @override
  Future<void> setLastDarkTheme(bool value) =>
      CacheHelper.setLastDarkTheme(value);

  @override
  String languageCode(String? uid) => CacheHelper.languageCode(uid);

  @override
  Future<void> setLanguageCode(String uid, String code) =>
      CacheHelper.setLanguageCode(uid, code);

  @override
  String get lastLanguageCode => CacheHelper.lastLanguageCode;

  @override
  Future<void> setLastLanguageCode(String code) =>
      CacheHelper.setLastLanguageCode(code);
}