import 'package:openjlpt/src/core/utils/utils.dart';
import 'package:openjlpt/src/features/setting/data/models/models.dart';

abstract class SettingRepository {
  // Future<User> getUser(String userId);

  Future<void> changeAppTheme(AppThemeType type);

  Future<void> createVocabulary(CreateVocabModel vocab);

}
