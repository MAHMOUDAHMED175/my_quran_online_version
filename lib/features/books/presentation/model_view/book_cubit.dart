import 'package:my_quran/features/books/domain/entity/book_entity.dart';
import 'package:my_quran/features/books/domain/use_cases/get_books_use_case.dart';
import 'package:my_quran/features/books/presentation/model_view/book_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BookCubit extends Cubit<BookState> {
  final GetBooksUseCase getBooksUseCase;

  BookCubit(this.getBooksUseCase) : super(InitialBookState());

  List<BookEntity> books = [];

  Future<void> getBooks({int page = 1}) async {
    emit(LoadingBookState());
    try {
      final fetchedBooks = await getBooksUseCase(page: page);
      books.addAll(fetchedBooks);
      emit(LoadedBookState(books: books));
    } on Exception catch (e) {
      emit(ErrorBookState(message: e.toString()));
    }
  }
}
