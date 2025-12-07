part of 'app_bloc.dart';

@immutable
sealed class AppEvent {}

class GetEnumsEvent extends AppEvent {
  final String type;

  GetEnumsEvent({required this.type});
}
class SwitchToCompanyEvent extends AppEvent {}

class SwitchToPersonalEvent extends AppEvent {}

class ChangeBottomNavIndexEvent extends AppEvent {
  final int index;
  ChangeBottomNavIndexEvent(this.index);
}
class ChangeTopNavIndexEvent extends AppEvent {
  final int index;
  ChangeTopNavIndexEvent(this.index);
}


class InitializeLanguageEvent extends AppEvent {}

class ChangeLanguagesEvent extends AppEvent {
  final String langCode;

  ChangeLanguagesEvent({required this.langCode});
}


