import 'package:openjlpt/src/features/library/domain/entities/entities.dart';

import '../sources/sources.dart';
import '../../domain/repositories/repositories.dart';

class ReviewRepositoryImp implements ReviewRepository {
  final ReviewRemoteDataSource remoteDataSource;
  ReviewRepositoryImp({required this.remoteDataSource});

  @override
  Future<List<VocabEntity>> getAllReview() async {
    return await remoteDataSource.getAllReview();
  }

  // ... example ...
  //
  // Future<User> getUser(String userId) async {
  //     return remoteDataSource.getUser(userId);
  //   }
  // ...
}
