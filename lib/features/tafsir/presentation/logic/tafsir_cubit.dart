import 'package:my_quran/features/tafsir/domain/use_cases/get_surah_tafsir_use_case.dart';
import 'package:my_quran/features/tafsir/presentation/logic/tafsir_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TafsirCubit extends Cubit<TafsirState> {
  final GetSurahTafsirUseCase getSurahTafsirUseCase;

  TafsirCubit(this.getSurahTafsirUseCase) : super(const TafsirState.initial());

  Future<void> fetchTafsir(int surahNumber) async {
    emit(const TafsirState.loading());
    final result = await getSurahTafsirUseCase(surahNumber);
    result.fold(
      (failure) => emit(TafsirState.error(failure.message)),
      (tafsir) => emit(TafsirState.success(tafsir)),
    );
  }
}
