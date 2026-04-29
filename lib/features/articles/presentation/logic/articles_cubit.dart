import 'package:my_quran/features/articles/domain/entity/article_entity.dart';
import 'package:my_quran/features/articles/domain/use_cases/get_articles_use_case.dart';
import 'package:my_quran/features/articles/presentation/logic/articles_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ArticlesCubit extends Cubit<ArticlesState> {
  final GetArticlesUseCase getArticlesUseCase;

  ArticlesCubit(this.getArticlesUseCase) : super(InitialArticlesState());

  List<ArticleEntity> articles = [];
  int currentPage = 1;
  int totalPages = 34; // 1671 items / 20 items per page

  Future<void> getArticles({int page = 1}) async {
    emit(LoadingArticlesState());
    try {
      currentPage = page;
      final fetchedArticles = await getArticlesUseCase(page: page);
      articles = fetchedArticles; // Replace articles instead of appending
      emit(LoadedArticlesState(articles: articles));
    } on Exception catch (e) {
      emit(ErrorArticlesState(message: e.toString()));
    }
  }

  void nextPage() {
    if (currentPage < totalPages) {
      getArticles(page: currentPage + 1);
    }
  }

  void previousPage() {
    if (currentPage > 1) {
      getArticles(page: currentPage - 1);
    }
  }
}
