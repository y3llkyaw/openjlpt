import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:openjlpt/src/core/utils/utils.dart';
import 'package:openjlpt/src/features/setting/data/models/models.dart';

part 'create_vocab_event.dart';
part 'create_vocab_state.dart';

class CreateVocabBloc extends Bloc<CreateVocabEvent, CreateVocabState> {
  CreateVocabBloc() : super(CreateVocabInitial()) {
    on<CreateVocabEvent>((event, emit) {});
    

    on<GetReadyEvent>((event, emit) {
      emit(
        CreateVocabReady(
          vocab: CreateVocabModel(
            chapter: 0,
            kana: "",
            kanji: "",
            meaning: "",
            partOfSpeech: "noun",
            note: "",
            example: "",
          ),
        ),
      );
    });

    on<UpdateKanaEvent>((event, emit) {
      if (state is CreateVocabReady) {
        final currentState = state as CreateVocabReady;
        emit(
          CreateVocabReady(
            vocab: currentState.vocab.copyWith(kana: event.kana),
            isLegal: isLegal(currentState.vocab.copyWith(kana: event.kana)),
          ),
        );
      }
    });

    on<UpdateKanjiEvent>((event, emit) {
      if (state is CreateVocabReady) {
        final currentState = state as CreateVocabReady;

        emit(
          CreateVocabReady(
            vocab: currentState.vocab.copyWith(kanji: event.kanji),
            isLegal: isLegal(currentState.vocab.copyWith(kanji: event.kanji)),
          ),
        );
      }
    });

    on<UpdateChapterEvent>((event, emit) {
      if (state is CreateVocabReady) {
        final currentState = state as CreateVocabReady;
        emit(
          CreateVocabReady(
            vocab: currentState.vocab.copyWith(
              chapter: int.tryParse(event.chapter),
            ),
            isLegal: isLegal(
              currentState.vocab.copyWith(chapter: int.tryParse(event.chapter)),
            ),
          ),
        );
      }
    });

    on<UpdateNoteEvent>((event, emit) {
      if (state is CreateVocabReady) {
        final currentState = state as CreateVocabReady;
        emit(
          CreateVocabReady(
            vocab: currentState.vocab.copyWith(note: event.note),
            isLegal: isLegal(currentState.vocab.copyWith(note: event.note)),
          ),
        );
      }
    });

    on<UpdateExampleEvent>((event, emit) {
      if (state is CreateVocabReady) {
        final currentState = state as CreateVocabReady;

        emit(
          CreateVocabReady(
            vocab: currentState.vocab.copyWith(example: event.example),
            isLegal: isLegal(
              currentState.vocab.copyWith(example: event.example),
            ),
          ),
        );
      }
    });

    on<UpdateMeaningEvent>((event, emit) {
      if (state is CreateVocabReady) {
        final currentState = state as CreateVocabReady;

        emit(
          CreateVocabReady(
            vocab: currentState.vocab.copyWith(meaning: event.meaning),
            isLegal: isLegal(
              currentState.vocab.copyWith(meaning: event.meaning),
            ),
          ),
        );
      }
    });

    on<UpdateCategoryEvent>((event, emit) {
      if (state is CreateVocabReady) {
        final currentState = state as CreateVocabReady;

        emit(
          CreateVocabReady(
            vocab: currentState.vocab.copyWith(
              partOfSpeech: event.category.name,
            ),
            isLegal: isLegal(
              currentState.vocab.copyWith(partOfSpeech: event.category.name),
            ),
          ),
        );
      }
    });
  }

  bool isLegal(CreateVocabModel model) {
    log(
      model.toString(),
      name:
          (model.chapter > 0 &&
                  model.kana != "" &&
                  model.meaning != "" &&
                  model.partOfSpeech != "")
              .toString(),
    );
    return model.chapter > 0 &&
        model.kana != "" &&
        model.meaning != "" &&
        model.partOfSpeech != "";
  }
}
