import 'package:freezed_annotation/freezed_annotation.dart';

part 'pagination_response.g.dart';

@JsonSerializable()
class PaginationResponse {
  final int page;
  final int limit;
  final int total;
  final int? totalPages;
  final bool? hasNext;

  PaginationResponse(
      {required this.page,
      required this.limit,
      required this.total,
      required this.totalPages,
      required this.hasNext});


  factory PaginationResponse.fromJson(Map<String,dynamic>json) => _$PaginationResponseFromJson(json);

  Map<String, dynamic> toJson() => _$PaginationResponseToJson(this);
}
