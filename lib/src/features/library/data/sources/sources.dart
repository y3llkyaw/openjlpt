import 'dart:developer';

import 'package:get_it/get_it.dart';
import 'package:openjlpt/src/features/library/data/models/models.dart';
import 'package:openjlpt/src/features/library/domain/entities/entities.dart';
import 'package:sqflite/sqflite.dart';

class LibraryRemoteDataSource {
  // Only for priavte use

  Future<void> addToReview(VocabEntity vocab) async {
    final getIt = GetIt.instance;
    Database db = getIt();
    await db.insert("srs", {"item_type": "vocab", "vocab_id": vocab.id});
  }

  Future<void> removeFromReview(VocabEntity vocab) async {
    final getIt = GetIt.instance;
    Database db = getIt();
    final result = await db.rawQuery("DELETE FROM srs WHERE vocab_id = ?", [
      vocab.id,
    ]);
    log("$result rows deleted from srs table");
  }

  Future<void> _addNewSameMeaning(int id1, int id2) async {
    final getIt = GetIt.instance;
    Database db = getIt();
    final List<int> idList = [id1, id2];
    idList.sort();
    await db.insert('same_meaning', {
      'vocab_id1': idList[0],
      'vocab_id2': idList[1],
    });
  }

  Future<int> _deleteSameMeaning(int id1, int id2) async {
    final getIt = GetIt.instance;
    Database db = getIt();
    final List<int> idList = [id1, id2];
    idList.sort();
    return await db.delete(
      'same_meaning',
      where: "vocab_id1=? AND vocab_id2=? ",
      whereArgs: [idList[0], idList[1]],
    );
  }

  Future<int> deleteVocab(int id) async {
    final getIt = GetIt.instance;
    Database db = getIt();
    return await db.delete("vocabularies", where: "id=?", whereArgs: [id]);
  }

  Future<List<Vocabulary>> getAllVocabularies() async {
    final getIt = GetIt.instance;
    Database db = getIt();
    final rows = await db.query('vocabularies', orderBy: "id");
    return rows.map((e) => Vocabulary.fromMap(e)).toList();
  }

  Future<void> updateVocab(VocabEntity vocab, VocabEntity original) async {
    final getIt = GetIt.instance;
    Database db = getIt();

    await db.update(
      'vocabularies',
      {
        "kana": vocab.kana,
        "kanji": vocab.kana,
        "chapter": vocab.chapter,
        "meaning": vocab.meaning,
        "note": vocab.note,
        "part_of_speech": vocab.partOfSpeech.name,
        "example": vocab.example,
      },
      where: "id=?",
      whereArgs: [vocab.id],
    );
    if (original.sameMeaning != vocab.sameMeaning) {
      log("same-meaning list is not equal");

      for (VocabEntity x in vocab.sameMeaning) {
        if (!original.sameMeaning.contains(x)) {
          log(x.kana, name: "create links");
          await _addNewSameMeaning(x.id, vocab.id);
        }
      }
      for (VocabEntity x in original.sameMeaning) {
        if (!vocab.sameMeaning.contains(x)) {
          log(x.kana, name: "delete links");
          await _deleteSameMeaning(x.id, vocab.id);
        }
      }
    }
    final result = await db.query(
      "vocabularies",
      where: "id=?",
      whereArgs: [vocab.id],
    );
    log(result.toString());
  }

  Future<List<int>> getAllChaperNumber() async {
    final getIt = GetIt.instance;
    Database db = getIt();
    final rows = await db.rawQuery(
      'SELECT DISTINCT chapter FROM vocabularies ORDER BY chapter ASC;',
    );
    return rows.map((e) => e['chapter'] as int).toList();
  }

  Future<List<Vocabulary>> getVocabByChapter(int chapter) async {
    final getIt = GetIt.instance;
    Database db = getIt();
    final rows = await db.rawQuery(
      '''
  SELECT
    vocabularies.*,
    vocabularies.id AS vocabulary_id,
    srs.*,
    srs.id AS srs_id,
    srs.vocab_id AS srs_vocab_id,
    COALESCE(
        (
            SELECT json_group_array(
                json_object(
                    'vocabulary_id', m.id,
                    'chapter', m.chapter,
                    'kanji', m.kanji,
                    'kana', m.kana,
                    'part_of_speech', m.part_of_speech,
                    'meaning', m.meaning,
                    'note', m.note,
                    'example', m.example
                )
            )
            FROM (
                SELECT DISTINCT m.*
                FROM same_meaning sm
                JOIN vocabularies m
                    ON m.id = CASE
                        WHEN sm.vocab_id1 = vocabularies.id THEN sm.vocab_id2
                        ELSE sm.vocab_id1
                    END
                WHERE (sm.vocab_id1 = vocabularies.id OR sm.vocab_id2 = vocabularies.id)
                  AND m.id <> vocabularies.id
                ORDER BY m.id
            ) m
        ),
        '[]'
    ) AS same_meaning
  FROM vocabularies
  LEFT JOIN srs
    ON vocabularies.id = srs.vocab_id
   AND srs.item_type = 'vocab'
  WHERE vocabularies.chapter = ?;
  
  ''',
      [chapter],
    );

    try {
      return rows.map((e) => Vocabulary.fromMap(e)).toList();
    } catch (e) {
      log(e.toString(), name: "error casting in source");
      return [];
    }
  }
}
