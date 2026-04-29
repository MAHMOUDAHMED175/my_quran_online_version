import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecase/get_search_quran_usecase.dart';
import 'search_quran_state.dart';

class SearchQuranCubit extends Cubit<SearchQuranState> {
  final GetSearchQuranUseCase _getSearchQuranUseCase;

  SearchQuranCubit(this._getSearchQuranUseCase)
    : super(const SearchQuranState.initial());

  Future<void> searchQuran(String text) async {
    if (text.isEmpty) {
      emit(const SearchQuranState.initial());
      return;
    }

    emit(const SearchQuranState.loading());

    final result = await _getSearchQuranUseCase(text);

    result.fold(
      (failure) {
        String message = failure.message;
        final error = message.toLowerCase();
        
        if (error.contains('timeout')) {
          message = 'عذراً، البحث استغرق وقتاً طويلاً. يرجى استخدام كلمات أكثر دقة للوصول للنتائج بسرعة.';
        } else if (error.contains('connection') || error.contains('network')) {
          message = 'يرجى التأكد من اتصالك بالإنترنت والمحاولة مرة أخرى.';
        } else if (error.contains('server') || error.contains('bad response')) {
          message = 'هناك مشكلة مؤقتة في خادم البحث، يرجى المحاولة لاحقاً.';
        } else {
          message = 'حدث خطأ غير متوقع، يرجى المحاولة مرة أخرى بكلمات بحث مختلفة.';
        }
        
        emit(SearchQuranState.error(message));
      },
      (results) => emit(SearchQuranState.success(results)),
    );
  }
}
