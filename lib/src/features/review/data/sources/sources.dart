import 'dart:developer';

import 'package:openjlpt/src/core/services/services.dart';
import 'package:openjlpt/src/features/library/data/models/models.dart';
import 'package:openjlpt/src/features/library/domain/entities/entities.dart';

class ReviewRemoteDataSource {
  // Make API call to fetch data and return object.
  // ...
  Future<List<VocabEntity>> getAllReview() async {
    final db = await DatabaseServices.instance.database;
    final rows = await db.rawQuery('''SELECT
          v.*,
          s.id AS srs_id,
          s.item_type,
          s.vocab_id,
          s.kanji_id,
          s.repetition,
          s.interval_days,
          s.ease_factor,
          s.due_at,
          s.last_quality,
          s.last_reviewed_at,
          s.total_reviews,
          s.lapses
      FROM vocabularies AS v
      INNER JOIN srs AS s
          ON s.vocab_id = v.id
      WHERE s.item_type = 'vocab';''');
    if (rows.isEmpty) {
      return [];
    }
    List<Vocabulary> listVocab = rows
        .map((e) => Vocabulary.fromMap(e))
        .toList();

    return listVocab.map((e) => e.toEntity(e)).toList();
  }
}
