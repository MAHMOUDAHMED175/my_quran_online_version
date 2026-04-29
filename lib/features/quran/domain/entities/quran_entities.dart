import 'package:freezed_annotation/freezed_annotation.dart';

part 'quran_entities.freezed.dart';

@freezed
class QuranResponseEntity with _$QuranResponseEntity {
  const factory QuranResponseEntity({required QuranDataEntity data}) =
      _QuranResponseEntity;
}

@freezed
class QuranDataEntity with _$QuranDataEntity {
  const factory QuranDataEntity({
    required List<SurahEntity> surahs,
    required EditionEntity edition,
  }) = _QuranDataEntity;
}

@freezed
class SurahEntity with _$SurahEntity {
  const factory SurahEntity({
    required int number,
    required String name,
    required String englishName,
    required String englishNameTranslation,
    required String revelationType,
    required List<AyahEntity> ayahs,
  }) = _SurahEntity;
}

@freezed
class AyahEntity with _$AyahEntity {
  const factory AyahEntity({
    required int number,
    required String audio,
    required List<String> audioSecondary,
    required String text,
    required int numberInSurah,
    required int juz,
    required int manzil,
    required int page,
    required int ruku,
    required int hizbQuarter,
    required bool sajda,
    @Default('') String translation,
  }) = _AyahEntity;
}

@freezed
class EditionEntity with _$EditionEntity {
  const factory EditionEntity({
    required String identifier,
    required String language,
    required String name,
    required String englishName,
    required String format,
    required String type,
  }) = _EditionEntity;
}
