import 'package:shared_preferences/shared_preferences.dart';

class CacheHelper {
  static late SharedPreferences _prefs;

  static const String _onBoardingKey = 'onBoarding';
  static const String _rememberedEmailKey = 'rememberedEmail';
  static const String _isDarkThemeKey = 'isDarkTheme';
  static const String _languageKey = 'languageCode';
  static const String _lastDarkThemeKey = 'lastDarkTheme';
  static const String _lastLanguageKey = 'lastLanguageCode';

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  static Future <void> setDoubleValue(
      {required String key, required double value}) async {
    await _prefs.setDouble(key, value);
  }

  static Future <void> setIntValue(
      {required String key, required int value}) async {
    await _prefs.setInt(key, value);
  }

  static Future <void> setStringValue(
      {required String key, required String value}) async {
    await _prefs.setString(key, value);
  }

  static Future <void> setBoolValue(
      {required String key, required bool value}) async {
    await _prefs.setBool(key, value);
  }

  static Future <void> setValue(
      {required String key, required dynamic value}) async {
    if (value is int) {
      setIntValue(key: key, value: value);
    } else if (value is String) {
      setStringValue(key: key, value: value);
    } else if (value is double) {
      setDoubleValue(key: key, value: value);
    } else if (value is bool) {
      setBoolValue(key: key, value: value);
    }
  }

  static dynamic getValue({required String key}) {
    return _prefs.get(key);
  }

  static dynamic removeValue({required String key}) {
    return _prefs.remove(key);
  }

  static dynamic removeAllData() {
    return _prefs.clear();
  }

  // ---- onboarding ----

  static bool get hasSeenOnBoarding => _prefs.getBool(_onBoardingKey) ?? false;

  static Future<void> setOnBoardingSeen() =>
      _prefs.setBool(_onBoardingKey, true);

  // ---- remember me ----

  static String? get rememberedEmail => _prefs.getString(_rememberedEmailKey);

  static Future<void> setRememberedEmail(String? email) {
    if (email == null || email.isEmpty) {
      return _prefs.remove(_rememberedEmailKey);
    }
    return _prefs.setString(_rememberedEmailKey, email);
  }

  // ---- per-account settings (theme, language, favorites) ----
  // The key ends with the user id, so every account has its own settings
  // on this device. With no signed-in user the defaults are used.

  static String _scoped(String key, String? uid) => '${key}_${uid ?? 'guest'}';

  static bool isDarkTheme(String? uid) =>
      _prefs.getBool(_scoped(_isDarkThemeKey, uid)) ?? false;

  static Future<void> setDarkTheme(String uid, bool value) =>
      _prefs.setBool(_scoped(_isDarkThemeKey, uid), value);

  /// The theme of the last signed-in account. It is used by the screens that
  /// show while nobody is signed in (login, sign up), so after a logout the
  /// app keeps the look the user chose.
  static bool get lastDarkTheme => _prefs.getBool(_lastDarkThemeKey) ?? false;

  static Future<void> setLastDarkTheme(bool value) =>
      _prefs.setBool(_lastDarkThemeKey, value);

  /// The language of the last signed-in account, used while nobody is
  /// signed in (login, sign up), so a logout keeps the user's language.
  static String get lastLanguageCode =>
      _prefs.getString(_lastLanguageKey) ?? 'en';

  static Future<void> setLastLanguageCode(String code) =>
      _prefs.setString(_lastLanguageKey, code);

  static String languageCode(String? uid) =>
      _prefs.getString(_scoped(_languageKey, uid)) ?? 'en';

  static Future<void> setLanguageCode(String uid, String code) =>
      _prefs.setString(_scoped(_languageKey, uid), code);

}
