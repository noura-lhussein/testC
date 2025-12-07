import '../../../../core/helpers/prints.dart';
import '../../../../core/networking/api_envelope.dart';
import '../../../../core/networking/api_error_handler.dart';
import '../../../../core/networking/api_result.dart';

import '../../domain/entities/PasswordComplexity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_datasource.dart';


class AuthRepositoryImpl extends AuthRepository {
  final AuthDataSource dataSource;

  AuthRepositoryImpl({required this.dataSource});

  // ---------------------------------------------------------
  // 🔍 CHECK CURRENT LOGIN INFORMATION
  // ---------------------------------------------------------
  @override
  Future<ApiResult<ApiEnvelope<dynamic>>> getCurrentLoginInformations() async {
    try {
      final response = await dataSource.getCurrentLoginInformations();
      return ApiResult.success(response);
    } catch (error) {
      printRed(error.toString());
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }

  // ---------------------------------------------------------
  // 📦 GET EDITIONS FOR SIGN UP
  // ---------------------------------------------------------
  @override
  Future<ApiResult<ApiEnvelope<dynamic>>> getEditionsForSelect() async {
    try {
      final response = await dataSource.getEditionsForSelect();
      return ApiResult.success(response);
    } catch (error) {
      printRed(error.toString());
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }

  // ---------------------------------------------------------
  // 🔐 PASSWORD COMPLEXITY
  // ---------------------------------------------------------
  @override
  Future<ApiResult<ApiEnvelope<PasswordComplexity>>> getPasswordComplexity() async {
    try {
      final response = await dataSource.getPasswordComplexitySetting();
      return ApiResult.success(response);
    } catch (error) {
      printRed(error.toString());
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }

  // ---------------------------------------------------------
  // 🏢 CHECK TENANT NAME AVAILABILITY
  // ---------------------------------------------------------
  @override
  Future<ApiResult<ApiEnvelope<dynamic>>> isTenantAvailable(
      String tenantName) async {
    try {
      final response =
      await dataSource.isTenantAvailable({"tenancyName": tenantName});

      return ApiResult.success(response);
    } catch (error) {
      printRed(error.toString());
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }

  // ---------------------------------------------------------
  // 🏢 REGISTER TENANT
  // ---------------------------------------------------------
  @override
  Future<ApiResult<ApiEnvelope<dynamic>>> registerTenant({
    required String email,
    required String firstName,
    required String lastName,
    required String password,
    required int editionId,
    required String tenantName,
    required String timeZone,
  }) async {
    try {
      final body = {
        "adminEmailAddress": email,
        "adminFirstName": firstName,
        "adminLastName": lastName,
        "adminPassword": password,
        "captchaResponse": null,
        "editionId": editionId,
        "name": tenantName,
        "tenancyName": tenantName,
      };

      final response =
      await dataSource.registerTenant(body, timeZone);

      return ApiResult.success(response);
    } catch (error) {
      printRed(error.toString());
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }

  // ---------------------------------------------------------
  // 🔑 AUTHENTICATE (LOGIN)
  // ---------------------------------------------------------
  @override
  Future<ApiResult<ApiEnvelope<dynamic>>> authenticate({
    required String email,
    required String password,
    required String tenantName,
    required String timeZone,
  }) async {
    try {
      final body = {
        "tenantName": tenantName,
        "userNameOrEmailAddress": email,
        "password": password,
        "rememberClient": false,
        "returnUrl": null,
        "singleSignIn": false,
        "ianaTimeZone": timeZone,
      };

      final response = await dataSource.authenticate(body);
      return ApiResult.success(response);
    } catch (error) {
      printRed(error.toString());
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }
}
