import 'package:openjlpt/src/features/library/domain/entities/entities.dart';

import '../repositories/repositories.dart';

class GetReviewUseCase {
  final ReviewRepository repository;

  GetReviewUseCase({required this.repository});

  Future<List<VocabEntity>> execute() async {
    return await repository.getAllReview();
  }
}
