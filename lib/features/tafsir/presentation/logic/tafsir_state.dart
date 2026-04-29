import 'package:my_quran/features/tafsir/domain/entities/tafsir_entities.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'tafsir_state.freezed.dart';

@freezed
class TafsirState with _$TafsirState {
  const factory TafsirState.initial() = _Initial;
  const factory TafsirState.loading() = _Loading;
  const factory TafsirState.success(SurahTafsirEntity tafsir) = _Success;
  const factory TafsirState.error(String message) = _Error;
}
