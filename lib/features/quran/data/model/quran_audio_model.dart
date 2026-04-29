import 'package:freezed_annotation/freezed_annotation.dart';

part 'quran_audio_model.freezed.dart';
part 'quran_audio_model.g.dart';

@freezed
class QuranResponse with _$QuranResponse {
  const factory QuranResponse({QuranData? data}) = _QuranResponse;

  factory QuranResponse.fromJson(Map<String, dynamic> json) =>
      _$QuranResponseFromJson(json);
}

@freezed
class QuranData with _$QuranData {
  const factory QuranData({@Default([]) List<Surah> surahs, Edition? edition}) =
      _QuranData;

  factory QuranData.fromJson(Map<String, dynamic> json) =>
      _$QuranDataFromJson(json);
}

@freezed
class Surah with _$Surah {
  const factory Surah({
    @Default(0) int number,
    @Default('') String name,
    @Default('') String englishName,
    @Default('') String englishNameTranslation,
    @Default('') String revelationType,
    @Default([]) List<Ayah> ayahs,
  }) = _Surah;

  factory Surah.fromJson(Map<String, dynamic> json) => _$SurahFromJson(json);
}

@freezed
class Ayah with _$Ayah {
  const factory Ayah({
    @Default(0) int number,
    @Default('') String audio,
    @Default([]) List<String> audioSecondary,
    @Default('') String text,
    @Default(0) int numberInSurah,
    @Default(0) int juz,
    @Default(0) int manzil,
    @Default(0) int page,
    @Default(0) int ruku,
    @Default(0) int hizbQuarter,
    @JsonKey(fromJson: _sajdaFromJson) @Default(false) bool sajda,
  }) = _Ayah;

  factory Ayah.fromJson(Map<String, dynamic> json) => _$AyahFromJson(json);
}

bool _sajdaFromJson(dynamic json) {
  if (json is bool) {
    return json;
  }
  if (json is Map) {
    return true;
  }
  return false;
}

@freezed
class Edition with _$Edition {
  const factory Edition({
    @Default('') String identifier,
    @Default('') String language,
    @Default('') String name,
    @Default('') String englishName,
    @Default('') String format,
    @Default('') String type,
  }) = _Edition;

  factory Edition.fromJson(Map<String, dynamic> json) =>
      _$EditionFromJson(json);
}
