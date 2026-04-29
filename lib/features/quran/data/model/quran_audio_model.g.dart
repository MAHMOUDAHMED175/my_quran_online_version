// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quran_audio_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$QuranResponseImpl _$$QuranResponseImplFromJson(Map<String, dynamic> json) =>
    _$QuranResponseImpl(
      data: json['data'] == null
          ? null
          : QuranData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$QuranResponseImplToJson(_$QuranResponseImpl instance) =>
    <String, dynamic>{'data': instance.data};

_$QuranDataImpl _$$QuranDataImplFromJson(Map<String, dynamic> json) =>
    _$QuranDataImpl(
      surahs:
          (json['surahs'] as List<dynamic>?)
              ?.map((e) => Surah.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      edition: json['edition'] == null
          ? null
          : Edition.fromJson(json['edition'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$QuranDataImplToJson(_$QuranDataImpl instance) =>
    <String, dynamic>{'surahs': instance.surahs, 'edition': instance.edition};

_$SurahImpl _$$SurahImplFromJson(Map<String, dynamic> json) => _$SurahImpl(
  number: (json['number'] as num?)?.toInt() ?? 0,
  name: json['name'] as String? ?? '',
  englishName: json['englishName'] as String? ?? '',
  englishNameTranslation: json['englishNameTranslation'] as String? ?? '',
  revelationType: json['revelationType'] as String? ?? '',
  ayahs:
      (json['ayahs'] as List<dynamic>?)
          ?.map((e) => Ayah.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$$SurahImplToJson(_$SurahImpl instance) =>
    <String, dynamic>{
      'number': instance.number,
      'name': instance.name,
      'englishName': instance.englishName,
      'englishNameTranslation': instance.englishNameTranslation,
      'revelationType': instance.revelationType,
      'ayahs': instance.ayahs,
    };

_$AyahImpl _$$AyahImplFromJson(Map<String, dynamic> json) => _$AyahImpl(
  number: (json['number'] as num?)?.toInt() ?? 0,
  audio: json['audio'] as String? ?? '',
  audioSecondary:
      (json['audioSecondary'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  text: json['text'] as String? ?? '',
  numberInSurah: (json['numberInSurah'] as num?)?.toInt() ?? 0,
  juz: (json['juz'] as num?)?.toInt() ?? 0,
  manzil: (json['manzil'] as num?)?.toInt() ?? 0,
  page: (json['page'] as num?)?.toInt() ?? 0,
  ruku: (json['ruku'] as num?)?.toInt() ?? 0,
  hizbQuarter: (json['hizbQuarter'] as num?)?.toInt() ?? 0,
  sajda: json['sajda'] == null ? false : _sajdaFromJson(json['sajda']),
);

Map<String, dynamic> _$$AyahImplToJson(_$AyahImpl instance) =>
    <String, dynamic>{
      'number': instance.number,
      'audio': instance.audio,
      'audioSecondary': instance.audioSecondary,
      'text': instance.text,
      'numberInSurah': instance.numberInSurah,
      'juz': instance.juz,
      'manzil': instance.manzil,
      'page': instance.page,
      'ruku': instance.ruku,
      'hizbQuarter': instance.hizbQuarter,
      'sajda': instance.sajda,
    };

_$EditionImpl _$$EditionImplFromJson(Map<String, dynamic> json) =>
    _$EditionImpl(
      identifier: json['identifier'] as String? ?? '',
      language: json['language'] as String? ?? '',
      name: json['name'] as String? ?? '',
      englishName: json['englishName'] as String? ?? '',
      format: json['format'] as String? ?? '',
      type: json['type'] as String? ?? '',
    );

Map<String, dynamic> _$$EditionImplToJson(_$EditionImpl instance) =>
    <String, dynamic>{
      'identifier': instance.identifier,
      'language': instance.language,
      'name': instance.name,
      'englishName': instance.englishName,
      'format': instance.format,
      'type': instance.type,
    };
