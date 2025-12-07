// lib/core/networking/dio_helper.dart

import 'dart:async';
import 'package:untitled/core/networking/routing/routes.dart';
import 'package:dio/dio.dart';
import 'package:go_router/go_router.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:untitled/core/networking/api_constants.dart';
import '../../main.dart';
import '../../test_app.dart';

import '../helpers/database_helper_user.dart';
import 'dio_adapter_stub.dart'
    if (dart.library.io) 'dio_adapter_io.dart'
    if (dart.library.html) 'dio_adapter_web.dart';

class DioHelper {
  static late Dio _dio;
  static String? _token;
  static String? _refreshToken;
  static bool _isRefreshing = false;
  static final List<Function()> _refreshQueue = [];

  // ⚠️ تم إزالة الـ _offlineQueue لإلغاء منطق تعليق الطلبات

  static Future<void> init() async {
    _dio = Dio();
    // _token = await SecureDatabaseHelperUser.getAccessToken();
    // _refreshToken = await SecureDatabaseHelperUser.getRefreshToken();
    _initApiClient();
  }

  static bool isLogin() => _token != null && _token != 'null';

  static void _initApiClient() {
    _dio.options
      ..baseUrl = ApiConstants.apiBaseUrl
      ..connectTimeout = const Duration(seconds: 30)
      ..receiveTimeout = const Duration(seconds: 30)
      ..responseType = ResponseType.json
      ..headers = {
        'Authorization': _token != null ? 'Bearer $_token' : '',
        'Content-Type': 'application/json; charset=utf-8',
        'Accept-Charset': 'utf-8',
        'Accept': 'application/json',
        'Accept-Language': 'ar',
      };

    // 🌟 Logger كأول Interceptor لضمان التقاط كل شيء
    _dio.interceptors.insert(
      0,
      PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseBody: true,
        error: true,
        compact: true,
        maxWidth: 90,
      ),
    );
   

    // Interceptor الخاص بنا للتعامل مع token refresh
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          // السماح لطلبات التسجيل و التحقق من التعقيد و التحقق من Tenant بالمرور بدون توكن
          if (options.path.contains('TokenAuth/Authenticate') || // تسجيل الدخول
              options.path.contains(
                'TenantRegistration/RegisterTenant',
              ) || // تسجيل Tenant
              options.path.contains(
                'Profile/GetPasswordComplexitySetting',
              ) || // تعقيد كلمة المرور
              options.path.contains('Account/IsTenantAvailable')) {
            // توفر Tenant
            return handler.next(options);
          }

          // إضافة التوكن للطلبات الأخرى
          if (_token != null && _token!.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $_token';
          }

          return handler.next(options);
        },
        onError: (error, handler) async {
          // ... (منطق معالجة الأخطاء)
          return handler.next(error);
        },
      ),
    );

    configureDioAdapter(_dio);
  }

  static Future<void> setToken(String token) async {
    _token = token;
    _dio.options.headers['Authorization'] = 'Bearer $token';
    // await SecureDatabaseHelperUser.saveTokens(
    //   access: token,
    //   refresh: _refreshToken ?? '',
    // );
    print('Access token updated');
  }

  static Future<void> setTokens(String access, String refresh) async {
    _token = access;
    _refreshToken = refresh;
    _dio.options.headers['Authorization'] = 'Bearer $access';
   // await SecureDatabaseHelperUser.saveTokens(access: access, refresh: refresh);
    print('Tokens saved');
  }

  static void removeToken() {
    _token = null;
    _refreshToken = null;
    _dio.options.headers.remove('Authorization');
    print('🚪 Tokens removed');
  }

  static Dio get dio => _dio;

  static void setLanguage(String langCode) {
    _dio.options.headers['Accept-Language'] = langCode;
    print('🌐 Dio language set to $langCode');
  }
}
