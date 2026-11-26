import 'package:openjlpt/src/features/library/data/sources/sources.dart';
import 'package:openjlpt/src/features/library/domain/repositories/repositories.dart';

class LibraryRepositoryImp implements LibraryRepository {
  final LibraryRemoteDataSource remoteDataSource;
  LibraryRepositoryImp({required this.remoteDataSource});

  // ... example ...
  //
  // Future<User> getUser(String userId) async {
  //     return remoteDataSource.getUser(userId);
  //   }
  // ...
}
