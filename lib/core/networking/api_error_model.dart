import 'package:json_annotation/json_annotation.dart';

part 'api_error_model.g.dart';

@JsonSerializable(explicitToJson: true)
class ApiErrorModel {
  final String? message;
  final int? code;

  /// أخطاء ديناميكية (userID, password, email...)
  final Map<String, dynamic>? errors;

  ApiErrorModel({
    this.message,
    this.code,
    this.errors,
  });

  factory ApiErrorModel.fromJson(Map<String, dynamic> json) =>
      _$ApiErrorModelFromJson(json);

  Map<String, dynamic> toJson() => _$ApiErrorModelToJson(this);

  /// 👇 helper مهم لاستخراج رسالة واحدة للعرض
  String get readableMessage {
    if (errors != null && errors!.isNotEmpty) {
      final firstError = errors!.values.first;

      if (firstError is List && firstError.isNotEmpty) {
        return firstError.first.toString();
      }

      return firstError.toString();
    }

    return message ?? 'حدث خطأ غير متوقع';
  }
}
