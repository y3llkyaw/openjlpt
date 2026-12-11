part of 'update_vocab_bloc.dart';

abstract class UpdateVocabState extends Equatable {
  const UpdateVocabState();

  @override
  List<Object> get props => [];
}

final class UpdateVocabInitial extends UpdateVocabState {}

final class ReadyToEdit extends UpdateVocabState {
  final bool edited;
  final VocabEntity updatedVocab;
  final VocabEntity originalVocab;
  final List<VocabEntity> allVocabs;

  const ReadyToEdit({
    required this.edited,
    required this.updatedVocab,
    required this.originalVocab,
    required this.allVocabs
  });

  @override
  List<Object> get props => [edited, updatedVocab, originalVocab];
}
