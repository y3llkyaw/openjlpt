part of 'create_vocab_bloc.dart';

sealed class CreateVocabState extends Equatable {
  const CreateVocabState();

  @override
  List<Object> get props => [];
}

final class CreateVocabInitial extends CreateVocabState {
  const CreateVocabInitial();

  @override
  List<Object> get props => [];
}

final class CreateVocabReady extends CreateVocabState {
  final CreateVocabModel vocab;
  final bool isLegal;

  const CreateVocabReady({required this.vocab, this.isLegal = false});

  @override
  List<Object> get props => [vocab, isLegal];
}
