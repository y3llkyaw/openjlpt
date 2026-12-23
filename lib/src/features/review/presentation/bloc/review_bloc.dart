import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:openjlpt/src/features/library/domain/entities/entities.dart';
import 'package:openjlpt/src/features/review/domain/usecases/usecases.dart';
part 'review_event.dart';
part 'review_state.dart';

class ReviewBloc extends Bloc<ReviewEvent, ReviewState> {
  final GetReviewUseCase getReviewUseCase;

  ReviewBloc({required this.getReviewUseCase}) : super(ReviewInitial()) {
    on<ReviewEvent>((event, emit) {});

    on<GetReviewReadyEvent>((event, emit) async {
      final List<VocabEntity> list = await getReviewUseCase.execute();
      emit(ReviewReady(vocabs: list));
    });
  }
}
