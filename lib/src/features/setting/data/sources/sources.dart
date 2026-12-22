import 'package:openjlpt/src/core/services/services.dart';
import 'package:openjlpt/src/features/setting/data/models/models.dart';

class SettingRemoteDataSource {
  // Make API call to fetch data and return object.
  // ...

  Future<void> createVocabulary(CreateVocabModel vocab) async {
    final db = await DatabaseServices.instance.database;
    await db.insert("vocabularies", {
      "chapter": vocab.chapter,
      "part_of_speech": vocab.partOfSpeech,
      "kana": vocab.kana,
      "kanji": vocab.kanji,
      "meaning": vocab.meaning,
      "example": vocab.example,
      "note": vocab.note,
    });
  }
}
