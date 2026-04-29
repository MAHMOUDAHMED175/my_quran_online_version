import 'package:my_quran/features/articles/domain/entity/article_entity.dart';

abstract class ArticlesState {}

class InitialArticlesState extends ArticlesState {}

class LoadingArticlesState extends ArticlesState {}

class LoadedArticlesState extends ArticlesState {
  final List<ArticleEntity> articles;
  LoadedArticlesState({required this.articles});
}

class ErrorArticlesState extends ArticlesState {
  final String message;
  ErrorArticlesState({required this.message});
}
