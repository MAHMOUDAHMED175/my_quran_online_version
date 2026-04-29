import 'package:my_quran/features/books/domain/entity/book_entity.dart';

abstract class BookState {}

class InitialBookState extends BookState {}

class ErrorBookState extends BookState {
  final String message;
  ErrorBookState({required this.message});
}

class LoadingBookState extends BookState {}

class LoadedBookState extends BookState {
  final List<BookEntity> books;
  LoadedBookState({required this.books});
}
