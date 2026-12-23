import 'package:openjlpt/src/features/library/domain/entities/entities.dart';

abstract class LibraryRepository {
  Future<List<VocabEntity>> getVocabByChaper(int chapter);

  Future<List<int>> getAllChaperNumber();

  Future<void> updateVocab(VocabEntity vocab, VocabEntity orginal);
  
  Future<void> deleteVocab(VocabEntity vocab);

  Future<List<VocabEntity>> getAllVocabularies();

  Future<void> addToReview(VocabEntity vocab);

  Future<void> removeFromReview(VocabEntity vocab);
}
