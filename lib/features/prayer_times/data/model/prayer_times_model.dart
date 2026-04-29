import 'package:freezed_annotation/freezed_annotation.dart';

part 'prayer_times_model.freezed.dart';
part 'prayer_times_model.g.dart';

@freezed
class PrayerResponseModel with _$PrayerResponseModel {
  const factory PrayerResponseModel({
    int? code,
    String? status,
    @JsonKey(name: 'data') PrayerTimesDataModel? data,
  }) = _PrayerResponseModel;

  factory PrayerResponseModel.fromJson(Map<String, dynamic> json) =>
      _$PrayerResponseModelFromJson(json);
}

@freezed
class PrayerTimesDataModel with _$PrayerTimesDataModel {
  const factory PrayerTimesDataModel({
    @JsonKey(name: 'timings') PrayerTimingsModel? timings,
    @JsonKey(name: 'date') PrayerDateModel? date,
    @JsonKey(name: 'meta') PrayerMetaModel? meta,
  }) = _PrayerTimesDataModel;

  factory PrayerTimesDataModel.fromJson(Map<String, dynamic> json) =>
      _$PrayerTimesDataModelFromJson(json);
}

@freezed
class PrayerTimingsModel with _$PrayerTimingsModel {
  const factory PrayerTimingsModel({
    @JsonKey(name: 'Fajr') String? fajr,
    @JsonKey(name: 'Sunrise') String? sunrise,
    @JsonKey(name: 'Dhuhr') String? dhuhr,
    @JsonKey(name: 'Asr') String? asr,
    @JsonKey(name: 'Sunset') String? sunset,
    @JsonKey(name: 'Maghrib') String? maghrib,
    @JsonKey(name: 'Isha') String? isha,
    @JsonKey(name: 'Imsak') String? imsak,
    @JsonKey(name: 'Midnight') String? midnight,
    @JsonKey(name: 'Firstthird') String? firstthird,
    @JsonKey(name: 'Lastthird') String? lastthird,
  }) = _PrayerTimingsModel;

  factory PrayerTimingsModel.fromJson(Map<String, dynamic> json) =>
      _$PrayerTimingsModelFromJson(json);
}

@freezed
class PrayerDateModel with _$PrayerDateModel {
  const factory PrayerDateModel({
    String? readable,
    String? timestamp,
    @JsonKey(name: 'hijri') PrayerDateHijriModel? hijri,
    @JsonKey(name: 'gregorian') PrayerDateGregorianModel? gregorian,
  }) = _PrayerDateModel;

  factory PrayerDateModel.fromJson(Map<String, dynamic> json) =>
      _$PrayerDateModelFromJson(json);
}

@freezed
class PrayerDateHijriModel with _$PrayerDateHijriModel {
  const factory PrayerDateHijriModel({
    String? date,
    String? format,
    String? day,
    @JsonKey(name: 'weekday') PrayerDateWeekdayModel? weekday,
    @JsonKey(name: 'month') PrayerDateMonthModel? month,
    String? year,
  }) = _PrayerDateHijriModel;

  factory PrayerDateHijriModel.fromJson(Map<String, dynamic> json) =>
      _$PrayerDateHijriModelFromJson(json);
}

@freezed
class PrayerDateGregorianModel with _$PrayerDateGregorianModel {
  const factory PrayerDateGregorianModel({
    String? date,
    String? format,
    String? day,
    @JsonKey(name: 'weekday') PrayerDateWeekdayModel? weekday,
    @JsonKey(name: 'month') PrayerDateMonthModel? month,
    String? year,
  }) = _PrayerDateGregorianModel;

  factory PrayerDateGregorianModel.fromJson(Map<String, dynamic> json) =>
      _$PrayerDateGregorianModelFromJson(json);
}

@freezed
class PrayerDateWeekdayModel with _$PrayerDateWeekdayModel {
  const factory PrayerDateWeekdayModel({String? en, String? ar}) =
      _PrayerDateWeekdayModel;

  factory PrayerDateWeekdayModel.fromJson(Map<String, dynamic> json) =>
      _$PrayerDateWeekdayModelFromJson(json);
}

@freezed
class PrayerDateMonthModel with _$PrayerDateMonthModel {
  const factory PrayerDateMonthModel({int? number, String? en, String? ar}) =
      _PrayerDateMonthModel;

  factory PrayerDateMonthModel.fromJson(Map<String, dynamic> json) =>
      _$PrayerDateMonthModelFromJson(json);
}

@freezed
class PrayerMetaModel with _$PrayerMetaModel {
  const factory PrayerMetaModel({
    String? timezone,
    @JsonKey(name: 'method') PrayerMethodModel? method,
    String? school,
  }) = _PrayerMetaModel;

  factory PrayerMetaModel.fromJson(Map<String, dynamic> json) =>
      _$PrayerMetaModelFromJson(json);
}

@freezed
class PrayerMethodModel with _$PrayerMethodModel {
  const factory PrayerMethodModel({int? id, String? name}) = _PrayerMethodModel;

  factory PrayerMethodModel.fromJson(Map<String, dynamic> json) =>
      _$PrayerMethodModelFromJson(json);
}
