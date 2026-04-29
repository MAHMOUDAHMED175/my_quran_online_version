import 'package:my_quran/features/articles/data/model/article_model.dart';
import 'package:my_quran/features/hadith/data/data/apiServiceLesson.dart';

abstract class ArticlesRemoteDataSource {
  Future<List<ArticleModel>> getArticles({int page = 1});
}

class ArticlesRemoteDataSourceImpl implements ArticlesRemoteDataSource {
  final ApiServiseLesson apiService;

  ArticlesRemoteDataSourceImpl(this.apiService);

  @override
  Future<List<ArticleModel>> getArticles({int page = 1}) async {
    final response = await apiService.get(
      endpoints: '/paV29H2gm56kvLPy/main/articles/ar/ar/$page/150/json',
    );
    final data = response['data'] as List;
    return data
        .map((json) => ArticleModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }
}
