part of 'create_vocab_bloc.dart';

sealed class CreateVocabEvent extends Equatable {
  const CreateVocabEvent();

  @override
  List<Object> get props => [];
}

final class GetReadyEvent extends CreateVocabEvent {
  const GetReadyEvent();

  @override
  List<Object> get props => [];
}

final class UpdateKanaEvent extends CreateVocabEvent {
  final String kana;

  const UpdateKanaEvent(this.kana);

  @override
  List<Object> get props => [kana];
}

final class UpdateKanjiEvent extends CreateVocabEvent {
  final String kanji;

  const UpdateKanjiEvent(this.kanji);

  @override
  List<Object> get props => [kanji];
}

final class UpdateChapterEvent extends CreateVocabEvent {
  final String chapter;

  const UpdateChapterEvent(this.chapter);

  @override
  List<Object> get props => [chapter];
}

final class UpdateMeaningEvent extends CreateVocabEvent {
  final String meaning;

  const UpdateMeaningEvent(this.meaning);

  @override
  List<Object> get props => [meaning];
}

final class UpdateNoteEvent extends CreateVocabEvent {
  final String note;

  const UpdateNoteEvent(this.note);

  @override
  List<Object> get props => [note];
}

final class UpdateExampleEvent extends CreateVocabEvent {
  final String example;

  const UpdateExampleEvent(this.example);

  @override
  List<Object> get props => [example];
}

final class UpdateCategoryEvent extends CreateVocabEvent {
  final VocabType category;

  const UpdateCategoryEvent(this.category);

  @override
  List<Object> get props => [category];
}
