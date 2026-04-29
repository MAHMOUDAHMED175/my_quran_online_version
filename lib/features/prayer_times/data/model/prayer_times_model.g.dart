// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'prayer_times_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PrayerResponseModelImpl _$$PrayerResponseModelImplFromJson(
  Map<String, dynamic> json,
) => _$PrayerResponseModelImpl(
  code: (json['code'] as num?)?.toInt(),
  status: json['status'] as String?,
  data: json['data'] == null
      ? null
      : PrayerTimesDataModel.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$$PrayerResponseModelImplToJson(
  _$PrayerResponseModelImpl instance,
) => <String, dynamic>{
  'code': instance.code,
  'status': instance.status,
  'data': instance.data,
};

_$PrayerTimesDataModelImpl _$$PrayerTimesDataModelImplFromJson(
  Map<String, dynamic> json,
) => _$PrayerTimesDataModelImpl(
  timings: json['timings'] == null
      ? null
      : PrayerTimingsModel.fromJson(json['timings'] as Map<String, dynamic>),
  date: json['date'] == null
      ? null
      : PrayerDateModel.fromJson(json['date'] as Map<String, dynamic>),
  meta: json['meta'] == null
      ? null
      : PrayerMetaModel.fromJson(json['meta'] as Map<String, dynamic>),
);

Map<String, dynamic> _$$PrayerTimesDataModelImplToJson(
  _$PrayerTimesDataModelImpl instance,
) => <String, dynamic>{
  'timings': instance.timings,
  'date': instance.date,
  'meta': instance.meta,
};

_$PrayerTimingsModelImpl _$$PrayerTimingsModelImplFromJson(
  Map<String, dynamic> json,
) => _$PrayerTimingsModelImpl(
  fajr: json['Fajr'] as String?,
  sunrise: json['Sunrise'] as String?,
  dhuhr: json['Dhuhr'] as String?,
  asr: json['Asr'] as String?,
  sunset: json['Sunset'] as String?,
  maghrib: json['Maghrib'] as String?,
  isha: json['Isha'] as String?,
  imsak: json['Imsak'] as String?,
  midnight: json['Midnight'] as String?,
  firstthird: json['Firstthird'] as String?,
  lastthird: json['Lastthird'] as String?,
);

Map<String, dynamic> _$$PrayerTimingsModelImplToJson(
  _$PrayerTimingsModelImpl instance,
) => <String, dynamic>{
  'Fajr': instance.fajr,
  'Sunrise': instance.sunrise,
  'Dhuhr': instance.dhuhr,
  'Asr': instance.asr,
  'Sunset': instance.sunset,
  'Maghrib': instance.maghrib,
  'Isha': instance.isha,
  'Imsak': instance.imsak,
  'Midnight': instance.midnight,
  'Firstthird': instance.firstthird,
  'Lastthird': instance.lastthird,
};

_$PrayerDateModelImpl _$$PrayerDateModelImplFromJson(
  Map<String, dynamic> json,
) => _$PrayerDateModelImpl(
  readable: json['readable'] as String?,
  timestamp: json['timestamp'] as String?,
  hijri: json['hijri'] == null
      ? null
      : PrayerDateHijriModel.fromJson(json['hijri'] as Map<String, dynamic>),
  gregorian: json['gregorian'] == null
      ? null
      : PrayerDateGregorianModel.fromJson(
          json['gregorian'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$$PrayerDateModelImplToJson(
  _$PrayerDateModelImpl instance,
) => <String, dynamic>{
  'readable': instance.readable,
  'timestamp': instance.timestamp,
  'hijri': instance.hijri,
  'gregorian': instance.gregorian,
};

_$PrayerDateHijriModelImpl _$$PrayerDateHijriModelImplFromJson(
  Map<String, dynamic> json,
) => _$PrayerDateHijriModelImpl(
  date: json['date'] as String?,
  format: json['format'] as String?,
  day: json['day'] as String?,
  weekday: json['weekday'] == null
      ? null
      : PrayerDateWeekdayModel.fromJson(
          json['weekday'] as Map<String, dynamic>,
        ),
  month: json['month'] == null
      ? null
      : PrayerDateMonthModel.fromJson(json['month'] as Map<String, dynamic>),
  year: json['year'] as String?,
);

Map<String, dynamic> _$$PrayerDateHijriModelImplToJson(
  _$PrayerDateHijriModelImpl instance,
) => <String, dynamic>{
  'date': instance.date,
  'format': instance.format,
  'day': instance.day,
  'weekday': instance.weekday,
  'month': instance.month,
  'year': instance.year,
};

_$PrayerDateGregorianModelImpl _$$PrayerDateGregorianModelImplFromJson(
  Map<String, dynamic> json,
) => _$PrayerDateGregorianModelImpl(
  date: json['date'] as String?,
  format: json['format'] as String?,
  day: json['day'] as String?,
  weekday: json['weekday'] == null
      ? null
      : PrayerDateWeekdayModel.fromJson(
          json['weekday'] as Map<String, dynamic>,
        ),
  month: json['month'] == null
      ? null
      : PrayerDateMonthModel.fromJson(json['month'] as Map<String, dynamic>),
  year: json['year'] as String?,
);

Map<String, dynamic> _$$PrayerDateGregorianModelImplToJson(
  _$PrayerDateGregorianModelImpl instance,
) => <String, dynamic>{
  'date': instance.date,
  'format': instance.format,
  'day': instance.day,
  'weekday': instance.weekday,
  'month': instance.month,
  'year': instance.year,
};

_$PrayerDateWeekdayModelImpl _$$PrayerDateWeekdayModelImplFromJson(
  Map<String, dynamic> json,
) => _$PrayerDateWeekdayModelImpl(
  en: json['en'] as String?,
  ar: json['ar'] as String?,
);

Map<String, dynamic> _$$PrayerDateWeekdayModelImplToJson(
  _$PrayerDateWeekdayModelImpl instance,
) => <String, dynamic>{'en': instance.en, 'ar': instance.ar};

_$PrayerDateMonthModelImpl _$$PrayerDateMonthModelImplFromJson(
  Map<String, dynamic> json,
) => _$PrayerDateMonthModelImpl(
  number: (json['number'] as num?)?.toInt(),
  en: json['en'] as String?,
  ar: json['ar'] as String?,
);

Map<String, dynamic> _$$PrayerDateMonthModelImplToJson(
  _$PrayerDateMonthModelImpl instance,
) => <String, dynamic>{
  'number': instance.number,
  'en': instance.en,
  'ar': instance.ar,
};

_$PrayerMetaModelImpl _$$PrayerMetaModelImplFromJson(
  Map<String, dynamic> json,
) => _$PrayerMetaModelImpl(
  timezone: json['timezone'] as String?,
  method: json['method'] == null
      ? null
      : PrayerMethodModel.fromJson(json['method'] as Map<String, dynamic>),
  school: json['school'] as String?,
);

Map<String, dynamic> _$$PrayerMetaModelImplToJson(
  _$PrayerMetaModelImpl instance,
) => <String, dynamic>{
  'timezone': instance.timezone,
  'method': instance.method,
  'school': instance.school,
};

_$PrayerMethodModelImpl _$$PrayerMethodModelImplFromJson(
  Map<String, dynamic> json,
) => _$PrayerMethodModelImpl(
  id: (json['id'] as num?)?.toInt(),
  name: json['name'] as String?,
);

Map<String, dynamic> _$$PrayerMethodModelImplToJson(
  _$PrayerMethodModelImpl instance,
) => <String, dynamic>{'id': instance.id, 'name': instance.name};
