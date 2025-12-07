// import 'dart:convert';
// import 'package:flutter_secure_storage/flutter_secure_storage.dart';


// import '../../main.dart';

// class SecureDatabaseHelperUser {
//   static final _storage = const FlutterSecureStorage();

//   static const String _keyAccess = 'access_token';
//   static const String _keyFcmToken = 'fcm_token';
//   static const String _keyRefresh = 'refresh_token';
//   static const String _languageCode = 'language_code';
//   static const String _keyUser = 'user';

//   static Future<void> saveTokens({
//     required String access,
//     required String refresh,
//   }) async {
//     await _storage.write(key: _keyAccess, value: access);
//     await _storage.write(key: _keyRefresh, value: refresh);
//   }

//   static Future<void> saveFcmToken({
//     required String fcmToken,
//   }) async {
//     await _storage.write(key: _keyFcmToken, value: fcmToken);
//   }

//   static Future<String> getFcmToken() async {
//     return await _storage.read(key: _keyFcmToken) ?? 'null';
//   }

//   static Future<String> getAccessToken() async {
//     return await _storage.read(key: _keyAccess) ?? 'null';
//   }

//   static Future<String?> getRefreshToken() async {
//     return await _storage.read(key: _keyRefresh);
//   }

//   static Future<void> cacheLanguageCode(String code) async {
//     return await _storage.write(key: _languageCode , value: code);
//   }

//   static Future<String> getCachedLanguageCode() async {
//     return await _storage.read(key: _languageCode) ?? 'ar';
//   }

//   static Future<User?> getUser() async {
//     final userJson = await _storage.read(key: _keyUser);
//     if (userJson == null) {
//       return null;
//     }
//     final Map<String, dynamic> userMap = jsonDecode(userJson);
//     return User.fromJson(userMap);
//   }

//   static Future<void> deleteAll() async {
//     await _storage.deleteAll();
//   }

//   static Future<void> saveUser(User us) async {
//     await _storage.write(key: _keyUser, value: jsonEncode(us.toJson()));
//      user = await getUser();
//   }

//   static Future<void> deleteUser() async {
//     await _storage.delete(key: _keyUser);
//   }
// }
