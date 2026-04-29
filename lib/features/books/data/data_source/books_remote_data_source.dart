import 'package:my_quran/features/books/data/model/book.dart';
import 'package:my_quran/features/hadith/data/data/apiServiceLesson.dart';

abstract class BooksRemoteDataSource {
  Future<List<BookModel>> getBooks({int page = 1});
}

class BooksRemoteDataSourceImpl implements BooksRemoteDataSource {
  final ApiServiseLesson apiService;

  BooksRemoteDataSourceImpl(this.apiService);

  @override
  Future<List<BookModel>> getBooks({int page = 1}) async {
    final response = await apiService.get(
      endpoints: '/paV29H2gm56kvLPy/main/books/ar/ar/$page/25/json',
    );
    final data = response['data'] as List;
    return data
        .map((json) => BookModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }
}
