part of 'auth_bloc.dart';

@immutable
abstract class AuthState {}

class AuthInitial extends AuthState {}

class AuthLoadingState extends AuthState {}

class AuthErrorState extends AuthState {
  final String message;
  AuthErrorState({required this.message});
}

class CurrentLoginInfoLoadedState extends AuthState {
  final Map<String, dynamic> data;
  CurrentLoginInfoLoadedState(this.data);
}

class EditionsLoadedState extends AuthState {
 final dynamic result;
  EditionsLoadedState(this.result);
}

class PasswordComplexityLoadedState extends AuthState {
  final PasswordComplexity rules;
  PasswordComplexityLoadedState(this.rules);
}


class TenantAvailableState extends AuthState {
  final bool isAvailable;
  TenantAvailableState(this.isAvailable);
}

class RegisterTenantSuccessState extends AuthState {
  final Map<String, dynamic> data;
  RegisterTenantSuccessState(this.data);
}

class LoginSuccessState extends AuthState {
  final Map<String, dynamic> data;
  LoginSuccessState(this.data);
}
