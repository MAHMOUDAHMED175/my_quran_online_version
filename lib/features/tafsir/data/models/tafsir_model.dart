import 'package:my_quran/features/tafsir/domain/entities/tafsir_entities.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'tafsir_model.freezed.dart';
part 'tafsir_model.g.dart';

@freezed
class SurahTafsirModel with _$SurahTafsirModel {
  const factory SurahTafsirModel({required List<TafsirAyahModel> ayahs}) =
      _SurahTafsirModel;

  factory SurahTafsirModel.fromJson(Map<String, dynamic> json) =>
      _$SurahTafsirModelFromJson(json);

  const SurahTafsirModel._();

  SurahTafsirEntity toEntity() {
    return SurahTafsirEntity(ayahs: ayahs.map((e) => e.toEntity()).toList());
  }
}

@freezed
class TafsirAyahModel with _$TafsirAyahModel {
  const factory TafsirAyahModel({
    required int ayah,
    required int surah,
    required String text,
  }) = _TafsirAyahModel;

  factory TafsirAyahModel.fromJson(Map<String, dynamic> json) =>
      _$TafsirAyahModelFromJson(json);

  const TafsirAyahModel._();

  TafsirAyahEntity toEntity() {
    return TafsirAyahEntity(ayah: ayah, surah: surah, text: text);
  }
}
