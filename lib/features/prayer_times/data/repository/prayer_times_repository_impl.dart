import 'package:my_quran/core/services/network/failure.dart';
import 'package:my_quran/features/prayer_times/data/data_source/prayer_times_remote_data_source.dart';
import 'package:my_quran/features/prayer_times/data/mapper/prayer_times_mapper.dart';
import 'package:my_quran/features/prayer_times/domain/entities/prayer_times_entity.dart';
import 'package:my_quran/features/prayer_times/domain/repository/prayer_times_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class PrayerTimesRepositoryImpl implements PrayerTimesRepository {
  final PrayerTimesRemoteDataSource _remoteDataSource;

  PrayerTimesRepositoryImpl(this._remoteDataSource);

  @override
  Future<Either<Failure, PrayerResponseEntity>> getPrayerTimes({
    required double latitude,
    required double longitude,
    required String date,
  }) async {
    try {
      final response = await _remoteDataSource.getPrayerTimes(
        latitude: latitude,
        longitude: longitude,
        date: date,
      );
      return Right(response.toEntity());
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDiorError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }
}
