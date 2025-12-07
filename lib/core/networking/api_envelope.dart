import 'package:json_annotation/json_annotation.dart';

part 'api_envelope.g.dart';

@JsonSerializable(genericArgumentFactories: true)
class ApiEnvelope<T> {
  final T? result;
  final String? targetUrl;
  final bool success;
  final ApiError? error;
  final bool? unAuthorizedRequest;

  @JsonKey(name: "__abp")
  final bool? abp;

  ApiEnvelope({
    required this.success,
    this.result,
    this.targetUrl,
    this.error,
    this.unAuthorizedRequest,
    this.abp,
  });

  factory ApiEnvelope.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) =>
      _$ApiEnvelopeFromJson(json, fromJsonT);

  Map<String, dynamic> toJson(Object Function(T value) toJsonT) =>
      _$ApiEnvelopeToJson(this, toJsonT);
}

@JsonSerializable()
class ApiError {
  final int? code;
  final String? message;
  final String? details;

  ApiError({this.code, this.message, this.details});

  factory ApiError.fromJson(Map<String, dynamic> json) =>
      _$ApiErrorFromJson(json);
  Map<String, dynamic> toJson() => _$ApiErrorToJson(this);
}
