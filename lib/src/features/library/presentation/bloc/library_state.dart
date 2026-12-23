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
  final List<VocabEntity> viewVocabs;
  final String type;
  final bool isEditMode;

  const VocabReadyState({
    required this.vocabs,
    required this.viewVocabs,
    required this.isEditMode,
    this.type = "all",
  });

  @override
  List<Object> get props => [vocabs, viewVocabs, type, isEditMode];
}
