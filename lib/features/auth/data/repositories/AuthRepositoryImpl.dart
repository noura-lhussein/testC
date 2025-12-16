import '../../../../core/helpers/prints.dart';
import '../../../../core/networking/api_envelope.dart';
import '../../../../core/networking/api_error_handler.dart';
import '../../../../core/networking/api_result.dart';

import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_datasource.dart';

class AuthRepositoryImpl extends AuthRepository {
  final AuthDataSource dataSource;

  AuthRepositoryImpl({required this.dataSource});

  // ---------------------------------------------------------
  //  AUTHENTICATE (LOGIN)
  // ---------------------------------------------------------
  @override
  Future<ApiResult<ApiEnvelope<dynamic>>> authenticate({
    required String userID,
    required String password,
  }) async {
    try {
      final body = {"userID": userID, "password": password};

      final response = await dataSource.authenticate(body);
      return ApiResult.success(response);
    } catch (error) {
      printRed(error.toString());
     
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }
}
