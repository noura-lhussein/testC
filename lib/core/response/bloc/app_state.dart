part of 'app_bloc.dart';

enum AppMode { personal, company }

@immutable
class AppState {
  final AppMode appMode;
  final int currentIndex;
  final int currentIndexCompanyHomeScreen;
  final bool isLoading;

  const AppState({
    this.appMode = AppMode.personal,
    this.currentIndex = 0,
    this.currentIndexCompanyHomeScreen = 0,
    this.isLoading = false,
  });

  AppState copyWith({
    AppMode? appMode,
    int? currentIndex,
    int? currentIndexCompanyHomeScreen,
    bool? isLoading,
  }) {
    return AppState(
      appMode: appMode ?? this.appMode,
      currentIndex: currentIndex ?? this.currentIndex,
      isLoading: isLoading ?? this.isLoading,
      currentIndexCompanyHomeScreen:
          currentIndexCompanyHomeScreen ?? this.currentIndexCompanyHomeScreen,
    );
  }
}

final class AppInitial extends AppState {
  const AppInitial() : super(currentIndex: 0);
}

class SuccessGetEnumsStates extends AppState {
  const SuccessGetEnumsStates();
}

class LoadingGetEnumsStates extends AppState {}

class ErrorGetEnumsStates extends AppState {}

class ChangeAppModeState extends AppState {
  final AppMode mode;
  const ChangeAppModeState(this.mode);
}

class ChangeBottomNavIndexState extends AppState {
  final int index;
  const ChangeBottomNavIndexState(this.index);
}

class ChangedLanguagesCodeSuccessState extends AppState {
  final String languageCode;


  const ChangedLanguagesCodeSuccessState({
    required this.languageCode,

  });
}
