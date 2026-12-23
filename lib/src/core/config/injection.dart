import 'package:get_it/get_it.dart';
import 'package:material_ui/material_ui.dart';
import 'package:openjlpt/src/core/services/services.dart';
import 'package:openjlpt/src/features/library/data/implements/implements.dart';
import 'package:openjlpt/src/features/library/data/sources/sources.dart';
import 'package:openjlpt/src/features/library/domain/repositories/repositories.dart';
import 'package:openjlpt/src/features/library/domain/usecases/usecases.dart';
import 'package:openjlpt/src/features/library/presentation/bloc/library_bloc.dart';
import 'package:openjlpt/src/features/review/data/implements/implements.dart';
import 'package:openjlpt/src/features/review/data/sources/sources.dart';
import 'package:openjlpt/src/features/review/domain/repositories/repositories.dart';
import 'package:openjlpt/src/features/review/domain/usecases/usecases.dart';
import 'package:openjlpt/src/features/review/presentation/bloc/review_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DependencyInjection {
  static Future<void> init() async {
    WidgetsFlutterBinding.ensureInitialized();
    final getIt = GetIt.instance;

    final db = await DatabaseServices.instance.database;

    getIt.registerLazySingleton(() => db);

    final SharedPreferences prefs = await SharedPreferences.getInstance();
    getIt.registerLazySingleton(() => prefs);

    getIt.registerLazySingleton(() => DatabaseServices.instance.database);
    initLibraryBloc(getIt);
    initReviewBloc(getIt);
  }

  static void initLibraryBloc(GetIt getIt) {
    // Data Source
    getIt.registerLazySingleton<LibraryRemoteDataSource>(
      () => LibraryRemoteDataSource(),
    );
    // Repository
    getIt.registerLazySingleton<LibraryRepository>(
      () => LibraryRepositoryImp(remoteDataSource: getIt()),
    );
    // Use Cases
    getIt.registerLazySingleton(
      () => GetAllChapterUseCase(repository: getIt()),
    );
    getIt.registerLazySingleton(
      () => GetAllVocabulariesUseCase(repository: getIt()),
    );
    getIt.registerLazySingleton(
      () => GetVocabByChapterUseCase(repository: getIt()),
    );

    getIt.registerLazySingleton(
      () => AddVocabToReviewUseCase(repository: getIt()),
    );
    getIt.registerLazySingleton(
      () => RemoveVocabFromReviewUseCase(repository: getIt()),
    );
    getIt.registerLazySingleton(
      () => DeleteVocabUseCase(repository: getIt()),
    );
    getIt.registerLazySingleton(() => UpdateVocabUseCase(repository: getIt()));
    // BLoC (Factory so a fresh instance is created per route)
    getIt.registerFactory(
      () => LibraryBloc(
        deleteVocabUseCase: DeleteVocabUseCase(repository: getIt()),
        removeFromReviewUseCase: getIt(),
        addtoReviewUseCase: getIt(),
        getAllChapterUseCase: getIt(),
        getVocabByChapterUseCase: getIt(),
        updateVocabUseCase: getIt(),
      ),
    );
  }

  static void initReviewBloc(GetIt getIt) {
    getIt.registerLazySingleton<ReviewRemoteDataSource>(
      () => ReviewRemoteDataSource(),
    );

    getIt.registerLazySingleton<ReviewRepository>(
      () => ReviewRepositoryImp(remoteDataSource: getIt()),
    );

    getIt.registerLazySingleton(() => GetReviewUseCase(repository: getIt()));
    getIt.registerFactory(() => ReviewBloc(getReviewUseCase: getIt()));
  }
}
