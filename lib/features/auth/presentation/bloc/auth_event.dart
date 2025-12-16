part of 'auth_bloc.dart';

@immutable
abstract class AuthEvent {}


class AuthenticateEvent extends AuthEvent {
  final String userID;
  final String password;


  AuthenticateEvent({
    required this.userID,
    required this.password,
  });
}
