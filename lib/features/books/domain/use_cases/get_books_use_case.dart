import 'package:my_quran/features/books/domain/entity/book_entity.dart';
import 'package:my_quran/features/books/domain/repository/books_repository.dart';

class GetBooksUseCase {
  final BooksRepository repository;
  GetBooksUseCase(this.repository);

  Future<List<BookEntity>> call({int page = 1}) =>
      repository.getBooks(page: page);
}
