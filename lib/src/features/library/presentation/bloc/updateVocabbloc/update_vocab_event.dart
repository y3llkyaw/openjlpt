part of 'update_vocab_bloc.dart';

sealed class UpdateVocabEvent extends Equatable {
  const UpdateVocabEvent();

  @override
  List<Object> get props => [];
}

final class ReadyToEditEvent extends UpdateVocabEvent {
  final VocabEntity originalVocab;

  const ReadyToEditEvent({required this.originalVocab});

  @override
  List<Object> get props => [originalVocab];
}

final class UpdateKanaEvent extends UpdateVocabEvent {
  final String kana;

  const UpdateKanaEvent(this.kana);

  @override
  List<Object> get props => [kana];
}

final class UpdateKanjiEvent extends UpdateVocabEvent {
  final String kanji;

  const UpdateKanjiEvent(this.kanji);

  @override
  List<Object> get props => [kanji];
}

final class UpdateChapterEvent extends UpdateVocabEvent {
  final String chapter;

  const UpdateChapterEvent(this.chapter);

  @override
  List<Object> get props => [chapter];
}

final class UpdateMeaningEvent extends UpdateVocabEvent {
  final String meaning;

  const UpdateMeaningEvent(this.meaning);

  @override
  List<Object> get props => [meaning];
}

final class UpdateNoteEvent extends UpdateVocabEvent {
  final String note;

  const UpdateNoteEvent(this.note);

  @override
  List<Object> get props => [note];
}

final class UpdateExampleEvent extends UpdateVocabEvent {
  final String example;

  const UpdateExampleEvent(this.example);

  @override
  List<Object> get props => [example];
}

final class UpdateCategory extends UpdateVocabEvent {
  final VocabType category;

  const UpdateCategory(this.category);

  @override
  List<Object> get props => [category];
}

final class RemoveSameMeaning extends UpdateVocabEvent {
  final VocabEntity entity;
  const RemoveSameMeaning({required this.entity});

  @override
  List<Object> get props => [entity];
}



final class AddSameMeaning extends UpdateVocabEvent {
  final VocabEntity entity;
  const AddSameMeaning({required this.entity});

  @override
  List<Object> get props => [entity];
}
