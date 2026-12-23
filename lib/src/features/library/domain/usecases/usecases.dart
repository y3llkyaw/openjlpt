import 'package:openjlpt/src/features/library/domain/entities/entities.dart';

import 'package:openjlpt/src/features/library/domain/repositories/repositories.dart';

class GetLibraryUseCase {
  final LibraryRepository repository;

  GetLibraryUseCase({required this.repository});
}

class GetVocabByChapterUseCase {
  final LibraryRepository repository;

  GetVocabByChapterUseCase({required this.repository});

  Future<List<VocabEntity>> execute(int chapter) async {
    return await repository.getVocabByChaper(chapter);
  }
}

class GetAllChapterUseCase {
  final LibraryRepository repository;
  GetAllChapterUseCase({required this.repository});

  Future<List<int>> execute() async {
    return await repository.getAllChaperNumber();
  }
}

class UpdateVocabUseCase {
  final LibraryRepository repository;
  UpdateVocabUseCase({required this.repository});

  Future<void> execute(VocabEntity vocab, VocabEntity original) async {
    await repository.updateVocab(vocab, original);
  }
}

class DeleteVocabUseCase {
  final LibraryRepository repository;
  DeleteVocabUseCase({required this.repository});

  Future<void> execute(VocabEntity vocab) async {
    await repository.deleteVocab(vocab);
  }
}

class GetAllVocabulariesUseCase {
  final LibraryRepository repository;
  GetAllVocabulariesUseCase({required this.repository});

  Future<List<VocabEntity>> execute() async {
    return await repository.getAllVocabularies();
  }
}

class AddVocabToReviewUseCase {
  final LibraryRepository repository;
  AddVocabToReviewUseCase({required this.repository});

  Future<void> execute(VocabEntity vocab) async {
    await repository.addToReview(vocab);
  }
}

class RemoveVocabFromReviewUseCase {
  final LibraryRepository repository;
  RemoveVocabFromReviewUseCase({required this.repository});

  Future<void> execute(VocabEntity vocab) async {
    await repository.removeFromReview(vocab);
  }
}
