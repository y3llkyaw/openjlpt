import 'package:openjlpt/src/features/library/data/sources/sources.dart';
import 'package:openjlpt/src/features/library/domain/entities/entities.dart';
import 'package:openjlpt/src/features/library/domain/repositories/repositories.dart';

class LibraryRepositoryImp implements LibraryRepository {
  final LibraryRemoteDataSource remoteDataSource;
  LibraryRepositoryImp({required this.remoteDataSource});

  @override
  Future<List<VocabEntity>> getVocabByChaper(int chapter) async {
    final vocabmodelList = await remoteDataSource.getVocabByChapter(chapter);
    return vocabmodelList.map((e) => e.toEntity(e)).toList();
  }

  @override
  Future<List<int>> getAllChaperNumber() async {
    return await remoteDataSource.getAllChaperNumber();
  }

  @override
  Future<void> updateVocab(VocabEntity vocab, VocabEntity original) async {
    await remoteDataSource.updateVocab(vocab, original);
  }

  @override
  Future<List<VocabEntity>> getAllVocabularies() {
    return remoteDataSource.getAllVocabularies().then((vocabmodelList) {
      return vocabmodelList.map((e) => e.toEntity(e)).toList();
    });
  }

  @override
  Future<void> addToReview(VocabEntity vocab) async {
    await remoteDataSource.addToReview(vocab);
  }

  @override
  Future<void> removeFromReview(VocabEntity vocab) async {
    await remoteDataSource.removeFromReview(vocab);
  }

  @override
  Future<void> deleteVocab(VocabEntity vocab) async {
    await remoteDataSource.deleteVocab(vocab.id);
  }

  // ... example ...
  //
  // Future<User> getUser(String userId) async {
  //     return remoteDataSource.getUser(userId);
  //   }
  // ...
}
