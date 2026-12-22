import 'package:openjlpt/src/core/utils/utils.dart';
import 'package:openjlpt/src/features/setting/data/models/models.dart';

import '../sources/sources.dart';
import '../../domain/repositories/repositories.dart';

class SettingRepositoryImp implements SettingRepository {
  final SettingRemoteDataSource remoteDataSource;
  SettingRepositoryImp({required this.remoteDataSource});

  @override
  Future<void> changeAppTheme(AppThemeType type) {
    throw UnimplementedError();
  }

  @override
  Future<void> createVocabulary(CreateVocabModel vocab) async {
    await remoteDataSource.createVocabulary(vocab);
  }

  // ... example ...
  //
  // Future<User> getUser(String userId) async {
  //     return remoteDataSource.getUser(userId);
  //   }
  // ...
}
