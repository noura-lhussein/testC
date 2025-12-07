import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class OfflineCacheService {
  OfflineCacheService(this._prefs);

  final SharedPreferences _prefs;

  static const _prefix = 'offline_cache';
  static const _timestampSuffix = '_timestamp';

  Future<void> write(String key, Object value) async {
    final encoded = jsonEncode(value);
    await _prefs.setString(_dataKey(key), encoded);
    await _prefs.setInt(
      _timestampKey(key),
      DateTime.now().millisecondsSinceEpoch,
    );
  }

  Map<String, dynamic>? read(String key) {
    final raw = _prefs.getString(_dataKey(key));
    if (raw == null) return null;
    return jsonDecode(raw) as Map<String, dynamic>;
  }

  DateTime? lastUpdated(String key) {
    final timestamp = _prefs.getInt(_timestampKey(key));
    if (timestamp == null) return null;
    return DateTime.fromMillisecondsSinceEpoch(timestamp);
  }

  bool has(String key) => _prefs.containsKey(_dataKey(key));

  Future<void> remove(String key) async {
    await _prefs.remove(_dataKey(key));
    await _prefs.remove(_timestampKey(key));
  }

  Future<void> clearAll() async {
    final keys = _prefs.getKeys()
        .where((key) => key.startsWith(_prefix))
        .toList(growable: false);

    for (final key in keys) {
      await _prefs.remove(key);
    }
  }

  String _dataKey(String key) => '${_prefix}_$key';

  String _timestampKey(String key) => '${_prefix}_${key}_$_timestampSuffix';
}

