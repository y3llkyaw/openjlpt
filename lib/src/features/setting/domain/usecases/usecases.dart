import 'package:openjlpt/src/core/utils/utils.dart';
import 'package:openjlpt/src/features/setting/data/models/models.dart';

import '../repositories/repositories.dart';

class GetSettingUseCase {
  final SettingRepository repository;

  GetSettingUseCase({required this.repository});

  // Future<User> execute(String userId) async {
  //   return userRepository.getUser(userId);
  // }
}

class ChangeAppThemeUseCase {
  final SettingRepository repository;

  ChangeAppThemeUseCase({required this.repository});

  Future<void> execute(AppThemeType type) {
    return repository.changeAppTheme(type);
  }
}

class CreateVocabularyUseCase {
  final SettingRepository repository;

  CreateVocabularyUseCase({required this.repository});

  Future<void> execute(CreateVocabModel vocab) {
    return repository.createVocabulary(vocab);
  }
}
