import 'package:my_quran/features/books/domain/entity/book_entity.dart';
import 'package:my_quran/features/books/domain/repository/books_repository.dart';
import 'package:my_quran/features/books/data/data_source/books_remote_data_source.dart';

class BooksRepositoryImpl implements BooksRepository {
  final BooksRemoteDataSource remoteDataSource;

  BooksRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<BookEntity>> getBooks({int page = 1}) async {
    final models = await remoteDataSource.getBooks(page: page);
    return models.map((model) => model.toEntity()).toList();
  }
}
