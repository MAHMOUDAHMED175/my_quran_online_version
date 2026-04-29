import 'package:my_quran/features/articles/domain/entity/article_entity.dart';

abstract class ArticlesRepository {
  Future<List<ArticleEntity>> getArticles({int page = 1});
}
