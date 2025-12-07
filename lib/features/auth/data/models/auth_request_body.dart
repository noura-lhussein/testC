import 'package:json_annotation/json_annotation.dart';

part 'auth_request_body.g.dart';

@JsonSerializable(includeIfNull: false)
class AuthRequestBody {
  final String? email;

  @JsonKey(includeIfNull: false)
  final String? name;
  @JsonKey(includeIfNull: false)
  final String? userId;
  @JsonKey(includeIfNull: false)
  final String? username;
  @JsonKey(includeIfNull: false)
  final String? phoneNumber;
  @JsonKey(includeIfNull: false)
  final String? phone;

 @JsonKey(includeIfNull: false)
  final String? otp;
 @JsonKey(includeIfNull: false)
  final String? confirmPassword;
  
  final String? password;

  AuthRequestBody( {this.email,this.confirmPassword, this.name, this.username, this.password,this.otp,this.phoneNumber,this.phone,this.userId});

  Map<String, dynamic> toJson() => _$AuthRequestBodyToJson(this);
}