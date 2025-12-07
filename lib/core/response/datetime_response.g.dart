// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'datetime_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DateTimeResponse _$DateTimeResponseFromJson(Map<String, dynamic> json) =>
    DateTimeResponse(
      reviewedAt: json['reviewedAt'] == null
          ? null
          : DateTime.parse(json['reviewedAt'] as String),
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
      approvedAt: json['approvedAt'] == null
          ? null
          : DateTime.parse(json['approvedAt'] as String),
    );

Map<String, dynamic> _$DateTimeResponseToJson(DateTimeResponse instance) =>
    <String, dynamic>{
      'reviewedAt': instance.reviewedAt?.toIso8601String(),
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
      'approvedAt': instance.approvedAt?.toIso8601String(),
    };
