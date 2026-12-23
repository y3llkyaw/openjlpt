import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:openjlpt/src/core/utils/utils.dart';
import 'package:openjlpt/src/features/library/domain/entities/entities.dart';
import 'package:openjlpt/src/features/library/domain/usecases/usecases.dart';

part 'library_event.dart';
part 'library_state.dart';

class LibraryBloc extends Bloc<LibraryEvent, LibraryState> {
  final GetVocabByChapterUseCase getVocabByChapterUseCase;
  final GetAllChapterUseCase getAllChapterUseCase;
  final UpdateVocabUseCase updateVocabUseCase;
  final AddVocabToReviewUseCase addtoReviewUseCase;
  final RemoveVocabFromReviewUseCase removeFromReviewUseCase;
  final DeleteVocabUseCase deleteVocabUseCase;

  LibraryBloc({
    required this.deleteVocabUseCase,
    required this.getVocabByChapterUseCase,
    required this.getAllChapterUseCase,
    required this.updateVocabUseCase,
    required this.addtoReviewUseCase,
    required this.removeFromReviewUseCase,
  }) : super(LibraryInitial()) {
    on<LibraryUpdateVocabDatabaseEvent>((event, emit) {
      updateVocabUseCase.execute(event.vocab, event.original);
    });

    on<LibraryGetVocabsByChapterEvent>((event, emit) async {
      emit(LoadingVocab());
      final vocabList = await getVocabByChapterUseCase.execute(event.chapter);
      emit(
        VocabReadyState(
          vocabs: vocabList,
          viewVocabs: vocabList,
          isEditMode: false,
        ),
      );
    });

    on<GetAllChaperEvent>((event, emit) async {
      emit(LoadingVocab());
      emit(ChaperReady(chapters: await getAllChapterUseCase.execute()));
    });

    on<LibraryUpdateVocabUiEvent>((event, emit) async {
      final current = state;
      if (current is VocabReadyState) {
        final targetVocab = event.vocabs[event.index];
        List<VocabEntity> viewVocabs = current.viewVocabs.toList();
        List<VocabEntity> oVocabs = current.vocabs.toList();

        int cindex = current.viewVocabs.indexOf(targetVocab);
        viewVocabs[cindex] = event.updatedVocab;

        int oindex = current.vocabs.indexOf(targetVocab);
        oVocabs[oindex] = event.updatedVocab;

        emit(
          VocabReadyState(
            vocabs: oVocabs,
            viewVocabs: viewVocabs,
            type: current.type,
            isEditMode: current.isEditMode,
          ),
        );
      }
    });

    on<FliterVocabEvent>((event, emit) {
      final current = state;
      if (current is VocabReadyState) {
        List<VocabEntity> list = [];
        if (event.filter == "all") {
          list = current.vocabs;
        } else {
          list = _filterVocab(event.filter, current.vocabs);
        }
        emit(
          VocabReadyState(
            vocabs: current.vocabs,
            viewVocabs: list,
            type: event.filter,
            isEditMode: current.isEditMode,
          ),
        );
      }
    });

    on<AddToReviewEvent>((event, emit) async {
      if (state is VocabReadyState) {
        final current = state as VocabReadyState;
        final vocabsIndex = current.vocabs.indexOf(event.entity);
        final viewVocabIndex = current.viewVocabs.indexOf(event.entity);
        if (vocabsIndex == -1 || viewVocabIndex == -1) return;
        List<VocabEntity> oVocabs = current.vocabs.toList();
        oVocabs[vocabsIndex] = oVocabs[vocabsIndex].copyWith(isInReview: true);
        List<VocabEntity> viewVocabs = current.viewVocabs.toList();
        viewVocabs[viewVocabIndex] = viewVocabs[viewVocabIndex].copyWith(
          isInReview: true,
        );
        await addtoReviewUseCase.execute(event.entity);
        emit(
          VocabReadyState(
            vocabs: oVocabs,
            viewVocabs: viewVocabs,
            isEditMode: current.isEditMode,
          ),
        );
      }
    });

    on<RemoveFromReviewEvent>((event, emit) async {
      if (state is VocabReadyState) {
        final current = state as VocabReadyState;
        final vocabsIndex = current.vocabs.indexOf(event.entity);
        final viewVocabIndex = current.viewVocabs.indexOf(event.entity);
        if (vocabsIndex == -1 || viewVocabIndex == -1) return;
        List<VocabEntity> oVocabs = current.vocabs.toList();
        oVocabs[vocabsIndex] = oVocabs[vocabsIndex].copyWith(isInReview: false);
        List<VocabEntity> viewVocabs = current.viewVocabs.toList();
        viewVocabs[viewVocabIndex] = viewVocabs[viewVocabIndex].copyWith(
          isInReview: false,
        );
        await removeFromReviewUseCase.execute(event.entity);
        emit(
          VocabReadyState(
            vocabs: oVocabs,
            viewVocabs: viewVocabs,
            isEditMode: current.isEditMode,
          ),
        );
      }
    });

    on<DeleteVocabEvent>((event, emit) async {
      if (state is VocabReadyState) {
        final current = state as VocabReadyState;
        final viewVocabs = current.viewVocabs.toList();
        final vocabs = current.vocabs.toList();
        viewVocabs.remove(event.entity);
        vocabs.remove(event.entity);
        await deleteVocabUseCase.execute(event.entity);
        emit(
          VocabReadyState(
            vocabs: vocabs,
            viewVocabs: viewVocabs,
            isEditMode: current.isEditMode,
          ),
        );
      }
    });

    on<ToggleEditModeEvent>((event, emit) {
      if (state is VocabReadyState) {
        final current = state as VocabReadyState;
        emit(
          VocabReadyState(
            vocabs: current.vocabs,
            viewVocabs: current.viewVocabs,
            isEditMode: !current.isEditMode,
          ),
        );
      }
    });
  }

  List<VocabEntity> _filterVocab(String filter, List<VocabEntity> list) {
    VocabType type = VocabType.noun;
    for (VocabType x in VocabType.values) {
      // ignore: unrelated_type_equality_checks
      if (x.name == filter) {
        log("filtering the ${x.name}");
        type = x;
      }
    }

    final newList = list.where((e) => e.partOfSpeech == type).toList();
    return newList.toList();
  }
}
