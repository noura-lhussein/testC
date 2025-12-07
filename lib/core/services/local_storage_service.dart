import 'package:shared_preferences/shared_preferences.dart';

/// Local Storage Service using SharedPreferences
/// This service handles all local data persistence operations
class LocalStorageService {
  final SharedPreferences _prefs;

  LocalStorageService(this._prefs);

  // Keys
  static const String _languageKey = 'app_language';
  static const String _themeKey = 'app_theme';
  static const String _usernameKey = 'user_name';

  // ===================== Language Methods =====================

  /// Save selected language code
  Future<bool> saveLanguageCode(String languageCode) async {
    return await _prefs.setString(_languageKey, languageCode);
  }

  /// Get saved language code, defaults to 'ar'
  String getLanguageCode() {
    return _prefs.getString(_languageKey) ?? 'en';
  }

  /// Check if language is saved
  bool hasLanguageCode() {
    return _prefs.containsKey(_languageKey);
  }

  /// Clear language preference
  Future<bool> clearLanguageCode() async {
    return await _prefs.remove(_languageKey);
  }

  // ===================== Theme Methods =====================

  /// Save theme mode
  Future<bool> saveThemeMode(String themeMode) async {
    return await _prefs.setString(_themeKey, themeMode);
  }

  /// Get saved theme mode
  String? getThemeMode() {
    return _prefs.getString(_themeKey);
  }

  // ===================== User Methods =====================

  /// Save user name
  Future<bool> saveUserName(String name) async {
    return await _prefs.setString(_usernameKey, name);
  }

  /// Get saved user name, defaults to empty string
  String getUserName() {
    return _prefs.getString(_usernameKey) ?? '';
  }

  /// Check if user name is saved
  bool hasUserName() {
    return _prefs.containsKey(_usernameKey);
  }

  /// Clear user name
  Future<bool> clearUserName() async {
    return await _prefs.remove(_usernameKey);
  }

  // ===================== General Methods =====================

  /// Clear all preferences
  Future<bool> clearAll() async {
    return await _prefs.clear();
  }
}
