part of 'review_bloc.dart';

abstract class ReviewEvent extends Equatable {
  const ReviewEvent();

  @override
  List<Object> get props => [];
}

class GetReviewReadyEvent extends ReviewEvent {
  const GetReviewReadyEvent();

  @override
  List<Object> get props => [];
}
