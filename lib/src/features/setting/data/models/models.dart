import 'package:equatable/equatable.dart';

class SettingModel {
  // ...
  // A model is a more generic term and can represent structured data used within an application.
  // ...
  // fromJson
  // ...
  // toJson
}

class CreateVocabModel extends Equatable {
  final int chapter;
  final String kana;
  final String kanji;
  final String meaning;
  final String partOfSpeech;
  final String? note;
  final String? example;

  const new({
    required this.chapter,
    required this.kana,
    required this.kanji,
    required this.meaning,
    required this.partOfSpeech,
    required this.note,
    required this.example,
  });

  CreateVocabModel copyWith({
    int? chapter,
    String? kana,
    String? kanji,
    String? meaning,
    String? partOfSpeech,
    String? note,
    String? example,
  }) {
    return CreateVocabModel(
      chapter: chapter ?? this.chapter,
      kana: kana ?? this.kana,
      kanji: kanji ?? this.kanji,
      meaning: meaning ?? this.meaning,
      partOfSpeech: partOfSpeech ?? this.partOfSpeech,
      note: note ?? this.note,
      example: example ?? this.example,
    );
  }

  @override
  List<Object?> get props => [
    chapter,
    kana,
    kanji,
    meaning,
    partOfSpeech,
    note,
    example,
  ];
}
