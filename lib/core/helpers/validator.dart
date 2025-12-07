import 'package:easy_localization/easy_localization.dart';

import 'app_regex.dart';

class Validator {
  static dynamic validatorPassword(value) {
    if (value == null || value.isEmpty) {
      return 'requiredField'.tr();
    } else if (!AppRegex.hasMinLength(value)) {
      return 'passwordLengthValidation'.tr();
    }
    if (!AppRegex.hasUpperCase(value)) {
      return 'passwordUppercaseValidation'.tr();
    }
    if (!AppRegex.hasNumber(value)) {
      return 'passwordDigitValidation'.tr();
    }
    if (!AppRegex.hasSpecialCharacter(value)) {
      return 'passwordSpecialCharacterValidation'.tr();
    }
  }

  static dynamic validatorEmail(value) {
    if (value == null || value.isEmpty) {
      return 'requiredField'.tr();
    } else if (!AppRegex.isEmailValid(value) && value.isNotEmpty) {
      return 'requiredEmail'.tr();
    } else {
      return null;
    }
  }

  static dynamic validatorNotEmpty(value) {
    if (value == null || value.isEmpty) {
      return 'requiredField'.tr();
    } else {
      return null;
    }
  }

  static dynamic validatorPhone(value) {
    if (value == null || value.isEmpty) {
      return 'requiredField'.tr();
    } else if (value.toString().length < 10) {
      return 'phoneNumberLengthValidation'.tr();
    } else {
      return null;
    }
  }
}
