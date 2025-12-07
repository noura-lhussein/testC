import '../../../../core/networking/api_envelope.dart';
import '../../../../core/networking/api_result.dart';
import '../entities/PasswordComplexity.dart';
import '../repositories/auth_repository.dart';


class AuthUseCase {
  final AuthRepository repository;

  AuthUseCase({required this.repository});

  // ---------------------------------------------------
  // 🔍 GET CURRENT LOGIN INFORMATION
  // ---------------------------------------------------
  Future<ApiResult<dynamic>> getCurrentLoginInformations() async {
    return await repository.getCurrentLoginInformations();
  }

  // ---------------------------------------------------
  // 📦 GET EDITIONS FOR SIGNUP
  // ---------------------------------------------------
  Future<ApiResult<dynamic>> getEditionsForSelect() async {
    return await repository.getEditionsForSelect();
  }

  // ---------------------------------------------------
  // 🔐 PASSWORD COMPLEXITY SETTINGS
  // ---------------------------------------------------
Future<ApiResult<PasswordComplexity>> getPasswordComplexity() async {
  final response = await repository.getPasswordComplexity();


  return response.when(
    success: (envelope) => ApiResult.success(envelope.result!),
    failure: (error) => ApiResult.failure(error),
  );
}


  // ---------------------------------------------------
  // 🏢 CHECK TENANT AVAILABILITY
  // ---------------------------------------------------
  Future<ApiResult<dynamic>> isTenantAvailable(
      String tenantName) async {
    return await repository.isTenantAvailable(tenantName);
  }

  // ---------------------------------------------------
  // 🏢 REGISTER TENANT + USER
  // ---------------------------------------------------
  Future<ApiResult<dynamic>> registerTenant({
    required String email,
    required String firstName,
    required String lastName,
    required String password,
    required int editionId,
    required String tenantName,
    required String timeZone,
  }) async {
    return await repository.registerTenant(
      email: email,
      firstName: firstName,
      lastName: lastName,
      password: password,
      editionId: editionId,
      tenantName: tenantName,
      timeZone: timeZone,
    );
  }

  // ---------------------------------------------------
  // 🔑 LOGIN / AUTHENTICATE
  // ---------------------------------------------------
  Future<ApiResult<dynamic>> authenticate({
    required String email,
    required String password,
    required String tenantName,
    required String timeZone,
  }) async {
    return await repository.authenticate(
      email: email,
      password: password,
      tenantName: tenantName,
      timeZone: timeZone,
    );
  }
}
