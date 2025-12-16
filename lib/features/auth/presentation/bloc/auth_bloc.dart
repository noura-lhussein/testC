import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:untitled/core/helpers/prints.dart';
import '../../../../core/networking/api_result.dart';
import '../../domain/usecases/auth_usecase.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthUseCase useCase;

  AuthBloc({required this.useCase}) : super(AuthInitial()) {
    on<AuthenticateEvent>(_authenticate);
  }

  FutureOr<void> _authenticate(
    AuthenticateEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoadingState());
    final response = await useCase.authenticate(
      userID: event.userID,
      password: event.password,
    );
    response.when(
      success: (data) => emit(LoginSuccessState(data.result)),
      failure: (error) {
       
        emit(AuthErrorState(message: error.apiErrorModel.message ?? ""));
      },
    );
  }
}
