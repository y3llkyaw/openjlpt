part of 'setting_bloc.dart';

abstract class SettingEvent extends Equatable {
  const SettingEvent();
  @override
  List<Object> get props => [];
}

class GetSettingReadyEvent extends SettingEvent {}

class ChangeThemeEvent extends SettingEvent {
  final AppThemeType theme;

  const ChangeThemeEvent(this.theme);
}



final class SubmitCreateEvent extends SettingEvent {
  final CreateVocabModel vocab;

  const SubmitCreateEvent(this.vocab);

  @override
  List<Object> get props => [vocab];
}
