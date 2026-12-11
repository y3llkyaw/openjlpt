part of 'library_bloc.dart';

abstract class LibraryState extends Equatable {
  const LibraryState();

  @override
  List<Object> get props => [];
}

class LibraryInitial extends LibraryState {}

class LoadingVocab extends LibraryState {}

class ChaperReady extends LibraryState {
  final List<int> chapters;
  const ChaperReady({required this.chapters});

  @override
  List<Object> get props => [chapters];
}

class VocabReadyState extends LibraryState {
  final List<VocabEntity> vocabs;

  const VocabReadyState({required this.vocabs});

  @override
  List<Object> get props => [vocabs];
}
