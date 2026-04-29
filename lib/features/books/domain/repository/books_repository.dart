import 'package:my_quran/features/books/domain/entity/book_entity.dart';

abstract class BooksRepository {
  Future<List<BookEntity>> getBooks({int page = 1});
}
