import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:get_it/get_it.dart';
import 'package:openjlpt/src/core/utils/utils.dart';
import 'package:openjlpt/src/features/setting/data/models/models.dart';
import 'package:openjlpt/src/features/setting/domain/usecases/usecases.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'setting_event.dart';
part 'setting_state.dart';

class SettingBloc extends Bloc<SettingEvent, SettingState> {
  final CreateVocabularyUseCase createVocabUsecase;

  SettingBloc({required this.createVocabUsecase}) : super(SettingInitial()) {
    on<SettingEvent>((event, emit) {});

    on<GetSettingReadyEvent>((event, emit) async {
      // emit(SettingReadyState(theme: e ));

      final getIt = GetIt.instance;
      SharedPreferences sharedPreferences = getIt.get();
      final theme = sharedPreferences.get("theme");
      AppThemeType type;
      switch (theme) {
        case 0:
          type = AppThemeType.dark;
          break;
        case 1:
          type = AppThemeType.light;
          break;
        case 2:
          type = AppThemeType.system;
          break;
        default:
          type = AppThemeType.light;
          await sharedPreferences.setInt("theme", 2);
          break;
      }
      log(type.toString(), name: "shared pref");
      emit(SettingReadyState(theme: type));
    });

    on<SubmitCreateEvent>((event, emit) async {
      await createVocabUsecase.execute(event.vocab);
    });

    on<ChangeThemeEvent>((event, emit) async {
      final getIt = GetIt.instance;
      SharedPreferences sharedPreferences = getIt.get();
      switch (event.theme) {
        case AppThemeType.dark:
          await sharedPreferences.setInt("theme", 0);
          break;
        case AppThemeType.light:
          await sharedPreferences.setInt("theme", 1);
          break;
        case AppThemeType.system:
          await sharedPreferences.setInt("theme", 2);
          break;
      }
      add(GetSettingReadyEvent());
      // emit(GetSettingReadyEvent());
    });
  }
}
