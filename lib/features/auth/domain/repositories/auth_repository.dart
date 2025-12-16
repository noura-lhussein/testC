import '../../../../core/networking/api_envelope.dart';
import '../../../../core/networking/api_result.dart';


abstract class AuthRepository {
 
  Future<ApiResult<ApiEnvelope<dynamic>>> authenticate({
    required String userID,
    required String password,

  });
}

