import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:openjlpt/src/features/setting/data/implements/implements.dart';
import 'package:openjlpt/src/features/setting/data/sources/sources.dart';
import 'package:openjlpt/src/features/setting/domain/usecases/usecases.dart';
import 'package:openjlpt/src/features/setting/presentation/bloc/setting_bloc.dart';

import 'src/core/config/config.dart';

import 'package:material_ui/material_ui.dart';

import 're_name.dart';

Future<void> main() async {
  //  Here we are calling the Dependency Injection
  await DependencyInjection.init();
  //  This is the main app
  runApp(
    BlocProvider(
      create: (context) => SettingBloc(
        createVocabUsecase: CreateVocabularyUseCase(
          repository: SettingRepositoryImp(
            remoteDataSource: SettingRemoteDataSource(),
          ),
        ),
      ),
      child: const RootApp(),
    ),
  );
}
