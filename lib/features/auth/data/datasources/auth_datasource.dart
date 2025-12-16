import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:untitled/core/networking/api_error_model.dart';
import '../../../../core/networking/api_envelope.dart';
import '../../../../core/networking/api_constants.dart';
part 'auth_datasource.g.dart';




@RestApi(baseUrl: ApiConstants.apiBaseUrl)
abstract class AuthDataSource {
  factory AuthDataSource(Dio dio, {String baseUrl}) = _AuthDataSource;


  @POST(ApiConstants.login)
  Future<ApiEnvelope<ApiErrorModel>> authenticate(
      @Body() Map<String, dynamic> body,
      );
}
