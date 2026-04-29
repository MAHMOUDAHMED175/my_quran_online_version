import 'package:freezed_annotation/freezed_annotation.dart';

part 'tajweed_entities.freezed.dart';

@freezed
class TajweedResponseEntity with _$TajweedResponseEntity {
  const factory TajweedResponseEntity({
    required List<TajweedVerseEntity> verses,
    required TajweedMetaEntity meta,
  }) = _TajweedResponseEntity;
}

@freezed
class TajweedVerseEntity with _$TajweedVerseEntity {
  const factory TajweedVerseEntity({
    required int id,
    required String verseKey,
    required String textUthmaniTajweed,
  }) = _TajweedVerseEntity;
}

@freezed
class TajweedMetaEntity with _$TajweedMetaEntity {
  const factory TajweedMetaEntity({required Map<String, dynamic> filters}) =
      _TajweedMetaEntity;
}
