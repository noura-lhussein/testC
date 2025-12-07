
import 'package:freezed_annotation/freezed_annotation.dart';

part 'datetime_response.g.dart';

@JsonSerializable()
class DateTimeResponse {
  final DateTime? reviewedAt;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final DateTime? approvedAt;

  DateTimeResponse({
    required this.reviewedAt,
    required this.createdAt,
    required this.updatedAt,
    required this.approvedAt,
  });


  factory DateTimeResponse.fromJson(Map<String,dynamic>json) => _$DateTimeResponseFromJson(json);
}
