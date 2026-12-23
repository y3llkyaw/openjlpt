import 'package:openjlpt/src/features/library/domain/entities/entities.dart';

abstract class ReviewRepository {
  Future<List<VocabEntity>> getAllReview();
}
