// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_request_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AuthRequestBody _$AuthRequestBodyFromJson(Map<String, dynamic> json) =>
    AuthRequestBody(
      email: json['email'] as String?,
      confirmPassword: json['confirmPassword'] as String?,
      name: json['name'] as String?,
      username: json['username'] as String?,
      password: json['password'] as String?,
      otp: json['otp'] as String?,
      phoneNumber: json['phoneNumber'] as String?,
      phone: json['phone'] as String?,
      userId: json['userId'] as String?,
    );

Map<String, dynamic> _$AuthRequestBodyToJson(AuthRequestBody instance) =>
    <String, dynamic>{
      'email': ?instance.email,
      'name': ?instance.name,
      'userId': ?instance.userId,
      'username': ?instance.username,
      'phoneNumber': ?instance.phoneNumber,
      'phone': ?instance.phone,
      'otp': ?instance.otp,
      'confirmPassword': ?instance.confirmPassword,
      'password': ?instance.password,
    };
