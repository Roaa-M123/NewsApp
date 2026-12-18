abstract class SettingsBaseRepository {
  bool get hasSeenOnBoarding;
  Future<void> setOnBoardingSeen();

  String? get rememberedEmail;
  Future<void> setRememberedEmail(String? email);

  bool isDarkTheme(String? uid);
  Future<void> setDarkTheme(String uid, bool value);
  bool get lastDarkTheme;
  Future<void> setLastDarkTheme(bool value);

  String languageCode(String? uid);
  Future<void> setLanguageCode(String uid, String code);
  String get lastLanguageCode;
  Future<void> setLastLanguageCode(String code);
}