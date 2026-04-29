import 'package:my_quran/features/prayer_times/domain/entities/prayer_times_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'prayer_times_state.freezed.dart';

@freezed
class PrayerTimesState with _$PrayerTimesState {
  const factory PrayerTimesState.initial() = _Initial;
  const factory PrayerTimesState.loading() = _Loading;
  const factory PrayerTimesState.loadingLocation() = _LoadingLocation;
  const factory PrayerTimesState.loaded(
    PrayerResponseEntity prayerData, {
    String? locationName,
  }) = _Loaded;
  const factory PrayerTimesState.error(String message) = _Error;
}
