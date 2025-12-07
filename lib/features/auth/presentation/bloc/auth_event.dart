part of 'auth_bloc.dart';

@immutable
abstract class AuthEvent {}

class GetCurrentLoginInfoEvent extends AuthEvent {}

class GetEditionsEvent extends AuthEvent {}

class GetPasswordComplexityEvent extends AuthEvent {}

class CheckTenantAvailabilityEvent extends AuthEvent {
  final String tenantName;
  CheckTenantAvailabilityEvent(this.tenantName);
}

class RegisterTenantEvent extends AuthEvent {
  final String email;
  final String firstName;
  final String lastName;
  final String password;
  final int editionId;
  final String tenantName;
  final String timeZone;

  RegisterTenantEvent({
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.password,
    required this.editionId,
    required this.tenantName,
    required this.timeZone,
  });
}

class AuthenticateEvent extends AuthEvent {
  final String email;
  final String password;
  final String tenantName;
  final String timeZone;

  AuthenticateEvent({
    required this.email,
    required this.password,
    required this.tenantName,
    required this.timeZone,
  });
}
