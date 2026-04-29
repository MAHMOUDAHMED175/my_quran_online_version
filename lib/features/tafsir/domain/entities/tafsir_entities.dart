import 'package:freezed_annotation/freezed_annotation.dart';

part 'tafsir_entities.freezed.dart';

@freezed
class SurahTafsirEntity with _$SurahTafsirEntity {
  const factory SurahTafsirEntity({required List<TafsirAyahEntity> ayahs}) =
      _SurahTafsirEntity;
}

@freezed
class TafsirAyahEntity with _$TafsirAyahEntity {
  const factory TafsirAyahEntity({
    required int ayah,
    required int surah,
    required String text,
  }) = _TafsirAyahEntity;
}
