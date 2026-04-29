import 'dart:convert';
import 'package:my_quran/features/hadith/data/data/apiServiceHadiths.dart';
import 'package:my_quran/features/hadith_book/data/model/books_hadiths.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'BooksHadithsState.dart';

class BookHadithsCubit extends Cubit<BookHadithsState> {
  BookHadithsCubit() : super(BooksHadithsInitial());
  ApiServiceHadiths apiServiceHadiths = ApiServiceHadiths();
  Future<void> getBooksHadiths() async {
    emit(BooksHadithsLoading());

    try {
      var response = await apiServiceHadiths.get(endpoints: '/books');
      print('API response: $response');

      final jsonMap = response is String ? jsonDecode(response) : response;

      if (jsonMap['data'] == null || (jsonMap['data'] as List).isEmpty) {
        emit(BooksHadithsError(error: 'لا توجد بيانات متاحة'));
        return;
      }

      // هنا الجزء اللي حولنا فيه البيانات بشكل آمن
      // final booksHadiths = (json['data'] as List)
      //     .map(
      //       (i) => BooksHadiths(
      //         name: BooksHadiths.getArabicName(i['id']?.toString() ?? ''),
      //         id: i['id']?.toString() ?? '', // force to string
      //         numberOfHadiths:
      //             int.tryParse(i['available'].toString()) ?? 0, // force to int
      //       ),
      //     )
      //     .toList();
      final booksHadiths = (jsonMap['data'] as List).map((i) {
        final idStr = i['id']?.toString() ?? '';
        final availableNum = i['available'] is int
            ? i['available'] as int
            : int.tryParse(i['available'].toString()) ?? 0;

        return BooksHadiths(
          name: BooksHadiths.getArabicName(idStr),
          id: idStr,
          numberOfHadiths: availableNum,
        );
      }).toList();

      emit(BooksHadithsLoaded(booksHadiths: booksHadiths));
    } catch (e) {
      print('Exception caught: $e');
      emit(BooksHadithsError(error: e.toString()));
    }
  }
}
