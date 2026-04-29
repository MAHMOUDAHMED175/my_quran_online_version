import 'package:my_quran/features/articles/domain/entity/article_entity.dart';
import 'package:my_quran/features/articles/domain/repository/articles_repository.dart';
import 'package:my_quran/features/articles/data/data_source/articles_remote_data_source.dart';

class ArticlesRepositoryImpl implements ArticlesRepository {
  final ArticlesRemoteDataSource remoteDataSource;

  ArticlesRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<ArticleEntity>> getArticles({int page = 1}) async {
    final models = await remoteDataSource.getArticles(page: page);
    return models.map((model) => model.toEntity()).toList();
  }
}
