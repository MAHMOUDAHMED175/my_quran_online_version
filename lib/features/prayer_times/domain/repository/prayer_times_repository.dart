import 'package:my_quran/core/services/network/failure.dart';
import 'package:my_quran/features/prayer_times/domain/entities/prayer_times_entity.dart';
import 'package:dartz/dartz.dart';

abstract class PrayerTimesRepository {
  Future<Either<Failure, PrayerResponseEntity>> getPrayerTimes({
    required double latitude,
    required double longitude,
    required String date, // DD-MM-YYYY
  });
}
