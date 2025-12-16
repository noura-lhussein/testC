import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import '../../services/local_storage_service.dart';
import '../../networking/dio_factory.dart';

part 'app_event.dart';
part 'app_state.dart';

class AppBloc extends Bloc<AppEvent, AppState> {
  final LocalStorageService localStorageService;

  AppBloc({required this.localStorageService}) : super(AppInitial()) {
    on<InitializeLanguageEvent>(_initializeLanguageFunction);
    on<ChangeLanguagesEvent>(_changeLangFunction);
    on<ChangeBottomNavIndexEvent>(_changeBottomNavIndexFunction);
  }

  String currentLanguage = 'ar';

  /// ---------------------------------------------------------------------------
  /// Initialize language from local storage
  /// ---------------------------------------------------------------------------
  FutureOr<void> _initializeLanguageFunction(
      InitializeLanguageEvent event, Emitter<AppState> emit) async {
    try {
      final savedLanguage = localStorageService.getLanguageCode();

      currentLanguage = savedLanguage;

      // Apply language to Dio headers
      DioHelper.setLanguage(savedLanguage);

      emit(ChangedLanguagesCodeSuccessState(languageCode: savedLanguage));
    } catch (e) {
      // fallback (should not happen normally)
      currentLanguage = 'en';
      emit(ChangedLanguagesCodeSuccessState(languageCode: 'en'));
    }
  }

  /// ---------------------------------------------------------------------------
  /// Change language event
  /// ---------------------------------------------------------------------------
  FutureOr<void> _changeLangFunction(
      ChangeLanguagesEvent event, Emitter<AppState> emit) async {
    try {
      currentLanguage = event.langCode;

      // Save to local storage
      await localStorageService.saveLanguageCode(event.langCode);

      // Update Dio headers
      DioHelper.setLanguage(event.langCode);

      emit(ChangedLanguagesCodeSuccessState(languageCode: event.langCode));
    } catch (e) {
      emit(ChangedLanguagesCodeSuccessState(languageCode: currentLanguage));
    }
  }

  /// ---------------------------------------------------------------------------
  /// Change Bottom Navigation Index
  /// ---------------------------------------------------------------------------
  FutureOr<void> _changeBottomNavIndexFunction(
      ChangeBottomNavIndexEvent event, Emitter<AppState> emit) async {
    emit(ChangeBottomNavIndexState(event.index));
  }
}
