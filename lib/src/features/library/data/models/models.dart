// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';
import 'dart:developer';

import 'package:equatable/equatable.dart';
import 'package:openjlpt/src/core/utils/utils.dart';
import 'package:openjlpt/src/features/library/domain/entities/entities.dart';

class LibraryModel {
  // ...
  // A model is a more generic term and can represent structured data used within an application.
  // ...
  // fromJson
  // ...
  // toJson
}

class Vocabulary extends Equatable {
  final int id;
  final int chapter;
  final String kana;
  final String kanji;
  final String meaning;
  final String partOfSpeech;
  final String? note;
  final String? example;
  final int? repetition;
  final int? intervaldays;
  final double? easefactor;
  final DateTime? duedate;
  final List<Vocabulary> sameMeaning;

  const Vocabulary({
    required this.id,
    required this.chapter,
    required this.kana,
    required this.kanji,
    required this.meaning,
    required this.partOfSpeech,
    this.note,
    this.example,
    this.repetition,
    this.easefactor,
    this.duedate,
    this.intervaldays,
    this.sameMeaning = const <Vocabulary>[],
  });

  factory Vocabulary.fromMap(Map<String, dynamic> map) {
    try {
      log(map['repetition'].toString());
      log(map['interval_days'].toString());

      return Vocabulary(
        id: (map['vocabulary_id'] ?? map['id']) as int,
        chapter: map['chapter'] as int,
        kana: map['kana'] as String,
        kanji: map['kanji'] as String? ?? '',
        meaning: map['meaning'] ?? '',
        partOfSpeech: map['part_of_speech'] as String,
        note: map['note'],
        example: map['example'],
        repetition: map['repetition'],
        easefactor: map['ease_factor'],
        intervaldays: map['interval_days'],
        duedate: map['due_at'] != null
            ? DateTime.fromMillisecondsSinceEpoch((map['due_at'] as int) * 1000)
            : null,
        sameMeaning: map['same_meaning'] != null
            ? (jsonDecode(map['same_meaning'] as String) as List<dynamic>)
                  .map((e) => Vocabulary.fromMap(e as Map<String, dynamic>))
                  .toList()
            : [],
      );
    } catch (e) {
      log(error: e, e.toString());
      return Vocabulary(
        id: (map['vocabulary_id'] ?? map['id']) as int,
        chapter: map['chapter'] as int,
        kana: map['kana'] as String,
        kanji: map['kanji'] as String? ?? '',
        meaning: map['meaning'] ?? '',
        partOfSpeech: map['part_of_speech'] as String,
        note: map['note'],
        example: map['example'],
        repetition: map['repetition'],
        easefactor: map['ease_factor'],
        intervaldays: map['interval_days'],
        duedate: map['due_at'] != null
            ? DateTime.fromMillisecondsSinceEpoch((map['due_at'] as int) * 1000)
            : null,
        sameMeaning: map['same_meaning'] != null
            ? (jsonDecode(map['same_meaning'] as String) as List<dynamic>)
                  .map((e) => Vocabulary.fromMap(e as Map<String, dynamic>))
                  .toList()
            : [],
      );
    }
  }

  VocabEntity toEntity(Vocabulary vocab) {
    return VocabEntity(
      id: vocab.id,
      chapter: vocab.chapter,
      kana: vocab.kana,
      kanji: vocab.kanji,
      meaning: vocab.meaning,
      partOfSpeech: VocabType.values.byName(vocab.partOfSpeech),
      note: vocab.note,
      example: vocab.example,
      repetition: vocab.repetition.toString(),
      intervaldays: vocab.intervaldays.toString(),
      easefactor: efToString(
        repetitions: vocab.repetition,
        easeFactor: vocab.easefactor,
      ),
      duedate: vocab.duedate.toString(),
      sameMeaning: vocab.sameMeaning.map((e) => toEntity(e)).toList(),
      isInReview: !(vocab.repetition == null && vocab.easefactor == null),
    );
  }

  @override
  List<Object> get props {
    return [
      id,
      chapter,
      kana,
      kanji,
      meaning,
      partOfSpeech,
      note ?? '',
      example ?? '',
    ];
  }
}

class Kanji extends Equatable {
  final int? id;
  final int kanjiNumber;
  final String kanji;
  final String? level;
  final String? kunyomi;
  final String? onyomi;
  final String? meaning;
  final String? examples;
  final List<Vocabulary> vocabularies;

  const Kanji({
    this.id,
    required this.kanjiNumber,
    required this.kanji,
    this.level,
    this.kunyomi,
    this.onyomi,
    this.meaning,
    this.examples,
    this.vocabularies = const <Vocabulary>[],
  });

  factory Kanji.fromMap(Map<String, dynamic> map) {
    return Kanji(
      id: map['id'] as int,
      kanjiNumber: map['kanji_number'] as int,
      kanji: map['kanji'] as String,
      level: map['level'] as String?,
      kunyomi: map['kunyomi'] as String?,
      onyomi: map['onyomi'] as String?,
      meaning: map['meaning'] as String?,
      examples: map['examples'] as String?,
      vocabularies: [],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'kanji_number': kanjiNumber,
      'kanji': kanji,
      'level': level,
      'kunyomi': kunyomi,
      'onyomi': onyomi,
      'meaning': meaning,
      'examples': examples,
    };
  }

  @override
  List<Object?> get props => [
    id,
    kanjiNumber,
    kanji,
    level,
    kunyomi,
    onyomi,
    meaning,
    examples,
    vocabularies,
  ];
}
