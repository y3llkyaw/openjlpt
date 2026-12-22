// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'setting_bloc.dart';

abstract class SettingState extends Equatable {
  const SettingState();

  @override
  List<Object> get props => [];
}

class SettingReadyState extends SettingState {
  final AppThemeType theme;
  const SettingReadyState({required this.theme});

  @override
  List<Object> get props => [theme];
}

class SettingInitial extends SettingState {
  
}
