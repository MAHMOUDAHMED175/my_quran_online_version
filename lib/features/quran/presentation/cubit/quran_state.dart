import 'package:my_quran/features/quran/domain/entities/quran_entities.dart';
import 'package:my_quran/features/quran/domain/entities/tajweed_entities.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'quran_state.freezed.dart';

@freezed
class QuranState with _$QuranState {
  const factory QuranState.initial() = _Initial;
  const factory QuranState.loading() = _Loading;
  const factory QuranState.loaded(QuranResponseEntity quranData) = _Loaded;
  const factory QuranState.error(String message) = _Error;
  const factory QuranState.tajweedLoading() = _TajweedLoading;
  const factory QuranState.tajweedLoaded(TajweedResponseEntity tajweedData) =
      _TajweedLoaded;
  const factory QuranState.tajweedError(String message) = _TajweedError;
}
