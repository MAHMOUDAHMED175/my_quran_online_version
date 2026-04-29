import 'package:my_quran/features/quran/domain/usecase/get_quran_data_usecase.dart';
import 'package:my_quran/features/quran/domain/usecase/get_tajweed_data_usecase.dart';
import 'package:my_quran/features/quran/presentation/cubit/quran_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class QuranCubit extends Cubit<QuranState> {
  final GetQuranDataUseCase getQuranDataUseCase;
  final GetTajweedDataUseCase getTajweedDataUseCase;

  QuranCubit(this.getQuranDataUseCase, this.getTajweedDataUseCase)
    : super(const QuranState.initial());

  Future<void> fetchQuranData() async {
    emit(const QuranState.loading());
    final result = await getQuranDataUseCase();
    result.fold(
      (failure) => emit(QuranState.error(failure.message)),
      (quranData) => emit(QuranState.loaded(quranData)),
    );
  }

  Future<void> fetchTajweedData(int surahNumber) async {
    emit(const QuranState.tajweedLoading());
    final result = await getTajweedDataUseCase(surahNumber);
    result.fold(
      (failure) => emit(QuranState.tajweedError(failure.message)),
      (tajweedData) => emit(QuranState.tajweedLoaded(tajweedData)),
    );
  }
}
