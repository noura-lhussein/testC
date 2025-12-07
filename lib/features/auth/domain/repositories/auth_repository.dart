import '../../../../core/networking/api_envelope.dart';
import '../../../../core/networking/api_result.dart';
import '../../data/models/auth_request_body.dart';
import '../entities/PasswordComplexity.dart';


abstract class AuthRepository {
  Future<ApiResult<ApiEnvelope<dynamic>>> getCurrentLoginInformations();
  Future<ApiResult<ApiEnvelope<dynamic>>> getEditionsForSelect();
  Future<ApiResult<ApiEnvelope<PasswordComplexity>>> getPasswordComplexity();
  Future<ApiResult<ApiEnvelope<dynamic>>> isTenantAvailable(String tenantName);
  Future<ApiResult<ApiEnvelope<dynamic>>> registerTenant({
    required String email,
    required String firstName,
    required String lastName,
    required String password,
    required int editionId,
    required String tenantName,
    required String timeZone,
  });
  Future<ApiResult<ApiEnvelope<dynamic>>> authenticate({
    required String email,
    required String password,
    required String tenantName,
    required String timeZone,
  });
}

