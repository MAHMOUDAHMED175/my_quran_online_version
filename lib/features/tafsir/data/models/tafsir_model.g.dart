// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tafsir_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SurahTafsirModelImpl _$$SurahTafsirModelImplFromJson(
  Map<String, dynamic> json,
) => _$SurahTafsirModelImpl(
  ayahs: (json['ayahs'] as List<dynamic>)
      .map((e) => TafsirAyahModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$$SurahTafsirModelImplToJson(
  _$SurahTafsirModelImpl instance,
) => <String, dynamic>{'ayahs': instance.ayahs};

_$TafsirAyahModelImpl _$$TafsirAyahModelImplFromJson(
  Map<String, dynamic> json,
) => _$TafsirAyahModelImpl(
  ayah: (json['ayah'] as num).toInt(),
  surah: (json['surah'] as num).toInt(),
  text: json['text'] as String,
);

Map<String, dynamic> _$$TafsirAyahModelImplToJson(
  _$TafsirAyahModelImpl instance,
) => <String, dynamic>{
  'ayah': instance.ayah,
  'surah': instance.surah,
  'text': instance.text,
};
