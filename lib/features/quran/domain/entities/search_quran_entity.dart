import 'package:freezed_annotation/freezed_annotation.dart';

part 'search_quran_entity.freezed.dart';

@freezed
class SearchQuranEntity with _$SearchQuranEntity {
  const factory SearchQuranEntity({required List<SearchAyahEntity> results}) =
      _SearchQuranEntity;
}

@freezed
class SearchAyahEntity with _$SearchAyahEntity {
  const factory SearchAyahEntity({
    required String ayahText,
    required String surahName,
    required int ayahNumber,
    required String tafsirText,
    required int surahIndex,
    required int ayahIndex,
  }) = _SearchAyahEntity;
}
