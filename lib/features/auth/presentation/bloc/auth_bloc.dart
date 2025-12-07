import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:untitled/features/auth/domain/entities/PasswordComplexity.dart';
import '../../../../core/networking/api_result.dart';
import '../../domain/usecases/auth_usecase.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthUseCase useCase;

  AuthBloc({required this.useCase}) : super(AuthInitial()) {
    on<GetCurrentLoginInfoEvent>(_getCurrentLoginInfo);
    on<GetEditionsEvent>(_getEditions);
    on<GetPasswordComplexityEvent>(_getPasswordComplexity);
    on<CheckTenantAvailabilityEvent>(_checkTenantAvailability);
    on<RegisterTenantEvent>(_registerTenant);
    on<AuthenticateEvent>(_authenticate);
  }

  FutureOr<void> _getCurrentLoginInfo(GetCurrentLoginInfoEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoadingState());
    final response = await useCase.getCurrentLoginInformations();
    response.when(
      success: (data) => emit(CurrentLoginInfoLoadedState(data.result)),
      failure: (error) => emit(AuthErrorState(message: error.apiErrorModel.message ?? "")),
    );
  }

  FutureOr<void> _getEditions(GetEditionsEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoadingState());
    final response = await useCase.getEditionsForSelect();
    response.when(
      success: (data) => emit(EditionsLoadedState(data.result)),
      failure: (error) => emit(AuthErrorState(message: error.apiErrorModel.message ?? "")),
    );
  }

  FutureOr<void> _getPasswordComplexity(GetPasswordComplexityEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoadingState());
    final response = await useCase.getPasswordComplexity();
    
    response.when(
      success: (data) => emit(PasswordComplexityLoadedState(data)),
      failure: (error) => emit(AuthErrorState(message: error.apiErrorModel.message ?? "")),
    );
  }

  FutureOr<void> _checkTenantAvailability(CheckTenantAvailabilityEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoadingState());
    final response = await useCase.isTenantAvailable(event.tenantName);
    response.when(
      success: (data) {
        final isAvailable = data.result["tenantId"] == null;
        emit(TenantAvailableState(isAvailable));
      },
      failure: (error) => emit(AuthErrorState(message: error.apiErrorModel.message ?? "")),
    );
  }

  FutureOr<void> _registerTenant(RegisterTenantEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoadingState());
    final response = await useCase.registerTenant(
      email: event.email,
      firstName: event.firstName,
      lastName: event.lastName,
      password: event.password,
      editionId: event.editionId,
      tenantName: event.tenantName,
      timeZone: event.timeZone,
    );
    response.when(
      success: (data) => emit(RegisterTenantSuccessState(data.result)),
      failure: (error) => emit(AuthErrorState(message: error.apiErrorModel.message ?? "")),
    );
  }

  FutureOr<void> _authenticate(AuthenticateEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoadingState());
    final response = await useCase.authenticate(
      email: event.email,
      password: event.password,
      tenantName: event.tenantName,
      timeZone: event.timeZone,
    );
    response.when(
      success: (data) => emit(LoginSuccessState(data.result)),
      failure: (error) => emit(AuthErrorState(message: error.apiErrorModel.message ?? "")),
    );
  }
}
