import 'package:my_quran/features/prayer_times/data/model/prayer_times_model.dart';
import 'package:my_quran/features/prayer_times/domain/entities/prayer_times_entity.dart';

extension PrayerResponseModelMapper on PrayerResponseModel {
  PrayerResponseEntity toEntity() {
    return PrayerResponseEntity(
      data:
          data?.toEntity() ??
          const PrayerTimesDataEntity(
            timings: PrayerTimingsEntity(
              fajr: '',
              sunrise: '',
              dhuhr: '',
              asr: '',
              sunset: '',
              maghrib: '',
              isha: '',
              imsak: '',
              midnight: '',
              firstthird: '',
              lastthird: '',
            ),
            date: PrayerDateEntity(
              readable: '',
              timestamp: '',
              hijri: PrayerDateHijriEntity(
                date: '',
                format: '',
                day: '',
                weekday: PrayerDateWeekdayEntity(en: ''),
                month: PrayerDateMonthEntity(number: 0, en: ''),
                year: '',
              ),
              gregorian: PrayerDateGregorianEntity(
                date: '',
                format: '',
                day: '',
                weekday: PrayerDateWeekdayEntity(en: ''),
                month: PrayerDateMonthEntity(number: 0, en: ''),
                year: '',
              ),
            ),
            meta: PrayerMetaEntity(timezone: '', method: '', school: ''),
          ),
    );
  }
}

extension PrayerTimesDataModelMapper on PrayerTimesDataModel {
  PrayerTimesDataEntity toEntity() {
    return PrayerTimesDataEntity(
      timings:
          timings?.toEntity() ??
          const PrayerTimingsEntity(
            fajr: '',
            sunrise: '',
            dhuhr: '',
            asr: '',
            sunset: '',
            maghrib: '',
            isha: '',
            imsak: '',
            midnight: '',
            firstthird: '',
            lastthird: '',
          ),
      date:
          date?.toEntity() ??
          PrayerDateEntity(
            readable: '',
            timestamp: '',
            hijri: PrayerDateHijriEntity(
              date: '',
              format: '',
              day: '',
              weekday: PrayerDateWeekdayEntity(en: ''),
              month: PrayerDateMonthEntity(number: 0, en: ''),
              year: '',
            ),
            gregorian: PrayerDateGregorianEntity(
              date: '',
              format: '',
              day: '',
              weekday: PrayerDateWeekdayEntity(en: ''),
              month: PrayerDateMonthEntity(number: 0, en: ''),
              year: '',
            ),
          ),
      meta:
          meta?.toEntity() ??
          const PrayerMetaEntity(timezone: '', method: '', school: ''),
    );
  }
}

extension PrayerTimingsModelMapper on PrayerTimingsModel {
  PrayerTimingsEntity toEntity() {
    return PrayerTimingsEntity(
      fajr: fajr ?? '',
      sunrise: sunrise ?? '',
      dhuhr: dhuhr ?? '',
      asr: asr ?? '',
      sunset: sunset ?? '',
      maghrib: maghrib ?? '',
      isha: isha ?? '',
      imsak: imsak ?? '',
      midnight: midnight ?? '',
      firstthird: firstthird ?? '',
      lastthird: lastthird ?? '',
    );
  }
}

extension PrayerDateModelMapper on PrayerDateModel {
  PrayerDateEntity toEntity() {
    return PrayerDateEntity(
      readable: readable ?? '',
      timestamp: timestamp ?? '',
      hijri:
          hijri?.toEntity() ??
          PrayerDateHijriEntity(
            date: '',
            format: '',
            day: '',
            weekday: PrayerDateWeekdayEntity(en: ''),
            month: PrayerDateMonthEntity(number: 0, en: ''),
            year: '',
          ),
      gregorian:
          gregorian?.toEntity() ??
          PrayerDateGregorianEntity(
            date: '',
            format: '',
            day: '',
            weekday: PrayerDateWeekdayEntity(en: ''),
            month: PrayerDateMonthEntity(number: 0, en: ''),
            year: '',
          ),
    );
  }
}

extension PrayerDateHijriModelMapper on PrayerDateHijriModel {
  PrayerDateHijriEntity toEntity() {
    return PrayerDateHijriEntity(
      date: date ?? '',
      format: format ?? '',
      day: day ?? '',
      weekday: weekday?.toEntity() ?? PrayerDateWeekdayEntity(en: ''),
      month: month?.toEntity() ?? PrayerDateMonthEntity(number: 0, en: ''),
      year: year ?? '',
    );
  }
}

extension PrayerDateGregorianModelMapper on PrayerDateGregorianModel {
  PrayerDateGregorianEntity toEntity() {
    return PrayerDateGregorianEntity(
      date: date ?? '',
      format: format ?? '',
      day: day ?? '',
      weekday: weekday?.toEntity() ?? PrayerDateWeekdayEntity(en: ''),
      month: month?.toEntity() ?? PrayerDateMonthEntity(number: 0, en: ''),
      year: year ?? '',
    );
  }
}

extension PrayerDateWeekdayModelMapper on PrayerDateWeekdayModel {
  PrayerDateWeekdayEntity toEntity() {
    return PrayerDateWeekdayEntity(en: en ?? '', ar: ar);
  }
}

extension PrayerDateMonthModelMapper on PrayerDateMonthModel {
  PrayerDateMonthEntity toEntity() {
    return PrayerDateMonthEntity(number: number ?? 0, en: en ?? '', ar: ar);
  }
}

extension PrayerMetaModelMapper on PrayerMetaModel {
  PrayerMetaEntity toEntity() {
    return PrayerMetaEntity(
      timezone: timezone ?? '',
      method: method?.name ?? '',
      school: school ?? '',
    );
  }
}
