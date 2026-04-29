import 'package:freezed_annotation/freezed_annotation.dart';

part 'prayer_times_entity.freezed.dart';

@freezed
class PrayerResponseEntity with _$PrayerResponseEntity {
  const factory PrayerResponseEntity({required PrayerTimesDataEntity data}) =
      _PrayerResponseEntity;
}

@freezed
class PrayerTimesDataEntity with _$PrayerTimesDataEntity {
  const factory PrayerTimesDataEntity({
    required PrayerTimingsEntity timings,
    required PrayerDateEntity date,
    required PrayerMetaEntity meta,
  }) = _PrayerTimesDataEntity;
}

@freezed
class PrayerTimingsEntity with _$PrayerTimingsEntity {
  const factory PrayerTimingsEntity({
    required String fajr,
    required String sunrise,
    required String dhuhr,
    required String asr,
    required String sunset,
    required String maghrib,
    required String isha,
    required String imsak,
    required String midnight,
    required String firstthird,
    required String lastthird,
  }) = _PrayerTimingsEntity;
}

@freezed
class PrayerDateEntity with _$PrayerDateEntity {
  const factory PrayerDateEntity({
    required String readable,
    required String timestamp,
    required PrayerDateHijriEntity hijri,
    required PrayerDateGregorianEntity gregorian,
  }) = _PrayerDateEntity;
}

@freezed
class PrayerDateHijriEntity with _$PrayerDateHijriEntity {
  const factory PrayerDateHijriEntity({
    required String date,
    required String format,
    required String day,
    required PrayerDateWeekdayEntity weekday,
    required PrayerDateMonthEntity month,
    required String year,
  }) = _PrayerDateHijriEntity;
}

@freezed
class PrayerDateGregorianEntity with _$PrayerDateGregorianEntity {
  const factory PrayerDateGregorianEntity({
    required String date,
    required String format,
    required String day,
    required PrayerDateWeekdayEntity weekday,
    required PrayerDateMonthEntity month,
    required String year,
  }) = _PrayerDateGregorianEntity;
}

@freezed
class PrayerDateWeekdayEntity with _$PrayerDateWeekdayEntity {
  const factory PrayerDateWeekdayEntity({required String en, String? ar}) =
      _PrayerDateWeekdayEntity;
}

@freezed
class PrayerDateMonthEntity with _$PrayerDateMonthEntity {
  const factory PrayerDateMonthEntity({
    required int number,
    required String en,
    String? ar,
  }) = _PrayerDateMonthEntity;
}

@freezed
class PrayerMetaEntity with _$PrayerMetaEntity {
  const factory PrayerMetaEntity({
    required String timezone,
    required String method,
    required String school,
  }) = _PrayerMetaEntity;
}
