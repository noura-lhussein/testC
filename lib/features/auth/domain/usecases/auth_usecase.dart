import '../../../../core/networking/api_envelope.dart';
import '../../../../core/networking/api_result.dart';
import '../repositories/auth_repository.dart';


class AuthUseCase {
  final AuthRepository repository;

  AuthUseCase({required this.repository});

  

  // ---------------------------------------------------
  //  LOGIN / AUTHENTICATE
  // ---------------------------------------------------
  Future<ApiResult<dynamic>> authenticate({
    required String userID,
    required String password,

  }) async {
    return await repository.authenticate(
      userID: userID,
      password: password,
     
    );
  }
}
