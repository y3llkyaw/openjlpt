// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';
import 'package:openjlpt/src/core/utils/utils.dart';

class LibraryEntity {
  const new();
  // ...
  // An entity represents a real-world object with a distinct identity.
}

class VocabEntity extends Equatable {
  final int id;
  final int chapter;
  final String kana;
  final String kanji;
  final String meaning;
  final VocabType partOfSpeech;
  final String? note;
  final String? example;
  final String? repetition;
  final String? intervaldays;
  final String? easefactor;
  final String? duedate;
  final List<VocabEntity> sameMeaning;
  final bool isInReview;

  const new({
    required this.id,
    required this.chapter,
    required this.kana,
    required this.kanji,
    required this.meaning,
    required this.partOfSpeech,
    required this.note,
    required this.example,
    required this.repetition,
    required this.intervaldays,
    required this.easefactor,
    required this.duedate,
    required this.sameMeaning,
    required this.isInReview,
  });

  @override
  List<Object?> get props => [
    id,
    kana,
    chapter,
    kanji,
    meaning,
    partOfSpeech,
    note,
    example,
    repetition,
    intervaldays,
    easefactor,
    duedate,
    sameMeaning,
    isInReview,
  ];

  VocabEntity copyWith({
    int? id,
    int? chapter,
    String? kana,
    String? kanji,
    String? meaning,
    VocabType? partOfSpeech,
    String? note,
    String? example,
    String? repetition,
    String? intervaldays,
    String? easefactor,
    String? duedate,
    List<VocabEntity>? sameMeaning,
    bool? isInReview,
  }) {
    return VocabEntity(
      id: id ?? this.id,
      chapter: chapter ?? this.chapter,
      kana: kana ?? this.kana,
      kanji: kanji ?? this.kanji,
      meaning: meaning ?? this.meaning,
      partOfSpeech: partOfSpeech ?? this.partOfSpeech,
      note: note ?? this.note,
      example: example ?? this.example,
      repetition: repetition ?? this.repetition,
      intervaldays: intervaldays ?? this.intervaldays,
      easefactor: easefactor ?? this.easefactor,
      duedate: duedate ?? this.duedate,
      sameMeaning: sameMeaning ?? this.sameMeaning,
      isInReview: isInReview ?? this.isInReview,
    );
  }
}
