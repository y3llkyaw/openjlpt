import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:openjlpt/src/features/library/domain/entities/entities.dart';
import 'package:openjlpt/src/features/library/domain/usecases/usecases.dart';

part 'library_event.dart';
part 'library_state.dart';

class LibraryBloc extends Bloc<LibraryEvent, LibraryState> {
  final GetVocabByChapterUseCase getVocabByChapterUseCase;
  final GetAllChapterUseCase getAllChapterUseCase;
  final UpdateVocabUseCase updateVocabUseCase;

  LibraryBloc({
    required this.getVocabByChapterUseCase,
    required this.getAllChapterUseCase,
    required this.updateVocabUseCase,
  }) : super(LibraryInitial()) {
    on<LibraryUpdateVocabDatabaseEvent>((event, emit) {
      updateVocabUseCase.execute(event.vocab, event.original);
    });

    on<LibraryGetVocabsByChapterEvent>((event, emit) async {
      emit(
        VocabReadyState(
          vocabs: await getVocabByChapterUseCase.execute(event.chapter),
        ),
      );
    });

    on<GetAllChaperEvent>((event, emit) async {
      emit(ChaperReady(chapters: await getAllChapterUseCase.execute()));
    });

    on<LibraryUpdateVocabUiEvent>((event, emit) async {
      final current = state;
      if (current is VocabReadyState) {
        final updatedVocabs = List<VocabEntity>.from(current.vocabs);
        updatedVocabs[event.index] = event.updatedVocab;
        emit(VocabReadyState(vocabs: updatedVocabs));
      }
    });
  }
}
