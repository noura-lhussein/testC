class ApiConstants {
  // BASE URL
  static const String url = "https://api.workiom.club";

  // Main API Base
  static const String apiBaseUrl = "$url/";

  // (لو تحتاج صور)
  static const String imageBaseUrl = "$url/storage/app/public/";

  // -------------------------------
  // 🔐 AUTH (Your Existing APIs)
  // -------------------------------
  static const String login = "auth/login";
  static const String register = "auth/register";
  static const String forgetPassword = "auth/forgot-password";
  static const String resetPassword = "auth/reset-password";

  // -------------------------------
  // 🌐 WORKIOM APIs (From Document)
  // -------------------------------

  /// SESSION
  static const String getCurrentLoginInformations =
      "/api/services/app/Session/GetCurrentLoginInformations";

  /// EDITIONS
  static const String getEditionsForSelect =
      "/api/services/app/TenantRegistration/GetEditionsForSelect";

  /// PASSWORD COMPLEXITY
  static const String getPasswordComplexitySetting =
      "/api/services/app/Profile/GetPasswordComplexitySetting";

  /// TENANT AVAILABILITY
  static const String isTenantAvailable =
      "/api/services/app/Account/IsTenantAvailable";

  /// REGISTER TENANT
  static const String registerTenant =
      "/api/services/app/TenantRegistration/RegisterTenant";

  /// AUTHENTICATE (LOGIN TOKEN)
  static const String authenticate = "/api/TokenAuth/Authenticate";
}


class ApiErrors {
  static const String badRequestError = "badRequestError";
  static const String noContent = "noContent";
  static const String forbiddenError = "forbiddenError";
  static const String unauthorizedError = "unauthorizedError";
  static const String notFoundError = "notFoundError";
  static const String conflictError = "conflictError";
  static const String internalServerError = "internalServerError";
  static const String usnknownError = "unknownError";
  static const String timeoutError = "timeoutError";
  static const String defaultError = "defaultError";
  static const String cacheError = "cacheError";
  static const String noInternetError = '';
  //LocaleKeys.checkInternetConnectiondialog;
  static const String loadingMessage = "loading_message";
  static const String retryAgainMessage = "retry_again_message";
  static const String ok = "Ok";
}
