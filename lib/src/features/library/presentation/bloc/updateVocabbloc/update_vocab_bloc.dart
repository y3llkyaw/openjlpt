import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:get_it/get_it.dart';
import 'package:openjlpt/src/core/utils/utils.dart';
import 'package:openjlpt/src/features/library/domain/entities/entities.dart';
import 'package:openjlpt/src/features/library/domain/usecases/usecases.dart';

part 'update_vocab_event.dart';
part 'update_vocab_state.dart';

class UpdateVocabBloc extends Bloc<UpdateVocabEvent, UpdateVocabState> {
  UpdateVocabBloc() : super(UpdateVocabInitial()) {
    on<ReadyToEditEvent>((event, emit) async {
      final getIt = GetIt.instance;
      GetAllVocabulariesUseCase getAllVocabulariesUseCase = getIt.get();
      final allVocabs = await getAllVocabulariesUseCase.execute();
      allVocabs.sort((a, b) => a.id);
      emit(
        ReadyToEdit(
          edited: false,
          updatedVocab: event.originalVocab,
          originalVocab: event.originalVocab,
          allVocabs: allVocabs,
        ),
      );
    });

    on<UpdateKanaEvent>((event, emit) {
      if (state is ReadyToEdit) {
        final currentState = state as ReadyToEdit;
        final updatedVocab = currentState.updatedVocab.copyWith(
          kana: event.kana,
        );
        emit(
          ReadyToEdit(
            edited: currentState.originalVocab != updatedVocab,
            updatedVocab: updatedVocab,
            originalVocab: currentState.originalVocab,
            allVocabs: currentState.allVocabs,
          ),
        );
      }
    });

    on<UpdateKanjiEvent>((event, emit) {
      if (state is ReadyToEdit) {
        final currentState = state as ReadyToEdit;
        final updatedVocab = currentState.updatedVocab.copyWith(
          kanji: event.kanji,
        );
        emit(
          ReadyToEdit(
            edited: currentState.originalVocab != updatedVocab,
            updatedVocab: updatedVocab,
            originalVocab: currentState.originalVocab,
            allVocabs: currentState.allVocabs,
          ),
        );
      }
    });

    on<UpdateChapterEvent>((event, emit) {
      if (state is ReadyToEdit) {
        final currentState = state as ReadyToEdit;
        final updatedVocab = currentState.updatedVocab.copyWith(
          chapter: int.parse(event.chapter),
        );
        emit(
          ReadyToEdit(
            edited: currentState.originalVocab != updatedVocab,
            updatedVocab: updatedVocab,
            originalVocab: currentState.originalVocab,
            allVocabs: currentState.allVocabs,
          ),
        );
      }
    });

    on<UpdateMeaningEvent>((event, emit) {
      if (state is ReadyToEdit) {
        final currentState = state as ReadyToEdit;
        final updatedVocab = currentState.updatedVocab.copyWith(
          meaning: event.meaning,
        );
        emit(
          ReadyToEdit(
            edited: currentState.originalVocab != updatedVocab,
            updatedVocab: updatedVocab,
            originalVocab: currentState.originalVocab,
            allVocabs: currentState.allVocabs,
          ),
        );
      }
    });

    on<UpdateNoteEvent>((event, emit) {
      if (state is ReadyToEdit) {
        final currentState = state as ReadyToEdit;
        final updatedVocab = currentState.updatedVocab.copyWith(
          note: event.note,
        );
        emit(
          ReadyToEdit(
            edited: currentState.originalVocab != updatedVocab,
            updatedVocab: updatedVocab,
            originalVocab: currentState.originalVocab,
            allVocabs: currentState.allVocabs,
          ),
        );
      }
    });

    on<UpdateExampleEvent>((event, emit) {
      if (state is ReadyToEdit) {
        final currentState = state as ReadyToEdit;
        final updatedVocab = currentState.updatedVocab.copyWith(
          example: event.example,
        );
        emit(
          ReadyToEdit(
            edited: currentState.originalVocab != updatedVocab,
            updatedVocab: updatedVocab,
            originalVocab: currentState.originalVocab,
            allVocabs: currentState.allVocabs,
          ),
        );
      }
    });

    on<UpdateCategory>((event, emit) {
      if (state is ReadyToEdit) {
        final currentState = state as ReadyToEdit;
        final updatedVocab = currentState.updatedVocab.copyWith(
          partOfSpeech: event.category,
        );
        emit(
          ReadyToEdit(
            edited: currentState.originalVocab != updatedVocab,
            updatedVocab: updatedVocab,
            originalVocab: currentState.originalVocab,
            allVocabs: currentState.allVocabs,
          ),
        );
      }
    });

    on<RemoveSameMeaning>((event, emit) {
      if (state is ReadyToEdit) {
        final currentState = state as ReadyToEdit;
        final sameMeaningList = List<VocabEntity>.of(
          currentState.updatedVocab.sameMeaning,
        );
        sameMeaningList.remove(event.entity);
        final updatedVocab = currentState.updatedVocab.copyWith(
          sameMeaning: sameMeaningList,
        );
        emit(
          ReadyToEdit(
            edited: currentState.originalVocab != updatedVocab,
            updatedVocab: updatedVocab,
            originalVocab: currentState.originalVocab,
            allVocabs: currentState.allVocabs,
          ),
        );
      }
    });

    on<AddSameMeaning>((event, emit) {
      if (state is ReadyToEdit) {
        final currentState = state as ReadyToEdit;
        final sameMeaningList = List<VocabEntity>.of(
          currentState.updatedVocab.sameMeaning,
        );
        sameMeaningList.add(event.entity);
        final updatedVocab = currentState.updatedVocab.copyWith(
          sameMeaning: sameMeaningList,
        );
        emit(
          ReadyToEdit(
            edited: currentState.originalVocab != updatedVocab,
            updatedVocab: updatedVocab,
            originalVocab: currentState.originalVocab,
            allVocabs: currentState.allVocabs,
          ),
        );
      }
    });
  }
}
