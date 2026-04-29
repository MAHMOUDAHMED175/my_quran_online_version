import 'package:my_quran/features/articles/domain/entity/article_entity.dart';
import 'package:my_quran/features/articles/domain/repository/articles_repository.dart';

class GetArticlesUseCase {
  final ArticlesRepository repository;
  GetArticlesUseCase(this.repository);

  Future<List<ArticleEntity>> call({int page = 1}) =>
      repository.getArticles(page: page);
}
