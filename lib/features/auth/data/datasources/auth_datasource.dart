import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../../../../core/networking/api_envelope.dart';
import '../../domain/entities/PasswordComplexity.dart';


import '../../../../core/networking/api_constants.dart';
part 'auth_datasource.g.dart';




@RestApi(baseUrl: ApiConstants.apiBaseUrl)
abstract class AuthDataSource {
  factory AuthDataSource(Dio dio, {String baseUrl}) = _AuthDataSource;

  // ------------------------------------------
  // 🔍 CHECK CURRENT LOGIN INFO
  // ------------------------------------------
  @GET(ApiConstants.getCurrentLoginInformations)
  Future<ApiEnvelope<dynamic>> getCurrentLoginInformations();

  // ------------------------------------------
  // 📦 GET EDITIONS FOR SIGNUP
  // ------------------------------------------
  @GET(ApiConstants.getEditionsForSelect)
  Future<ApiEnvelope<dynamic>> getEditionsForSelect();

  // ------------------------------------------
  // 🔐 PASSWORD COMPLEXITY RULES
  // ------------------------------------------
  @GET(ApiConstants.getPasswordComplexitySetting)
  Future<ApiEnvelope<PasswordComplexity>> getPasswordComplexitySetting();

  // ------------------------------------------
  // 🏢 CHECK TENANT AVAILABILITY
  // ------------------------------------------
  @POST(ApiConstants.isTenantAvailable)
  Future<ApiEnvelope<dynamic>> isTenantAvailable(
      @Body() Map<String, dynamic> body,
      );

  // ------------------------------------------
  // 🏢 REGISTER TENANT (SIGN UP)
  // ------------------------------------------
  @POST(ApiConstants.registerTenant)
  Future<ApiEnvelope<dynamic>> registerTenant(
      @Body() Map<String, dynamic> body,
      @Query("timeZone") String timeZone,
      );

  // ------------------------------------------
  // 🔑 AUTHENTICATE (LOGIN TOKEN)
  // ------------------------------------------
  @POST(ApiConstants.authenticate)
  Future<ApiEnvelope<dynamic>> authenticate(
      @Body() Map<String, dynamic> body,
      );
}
