part of 'library_bloc.dart';

abstract class LibraryEvent extends Equatable {
  const LibraryEvent();
  @override
  List<Object> get props => [];
}

class LibraryGetVocabsByChapterEvent extends LibraryEvent {
  final int chapter;
  const LibraryGetVocabsByChapterEvent({required this.chapter});

  @override
  List<Object> get props => [chapter];
}

class LibraryUpdateVocabUiEvent extends LibraryEvent {
  final List<VocabEntity> vocabs;
  final int index;
  final VocabEntity updatedVocab;

  const LibraryUpdateVocabUiEvent({
    required this.vocabs,
    required this.index,
    required this.updatedVocab,
  });

  @override
  List<Object> get props => [vocabs, index, updatedVocab];
}

class GetAllChaperEvent extends LibraryEvent {
  const GetAllChaperEvent();
}

class LibraryUpdateVocabDatabaseEvent extends LibraryEvent {
  final VocabEntity vocab;
  final VocabEntity original;

  const LibraryUpdateVocabDatabaseEvent({
    required this.vocab,
    required this.original,
  });
}

class FliterVocabEvent extends LibraryEvent {
  final String filter;

  const FliterVocabEvent({required this.filter});
}
