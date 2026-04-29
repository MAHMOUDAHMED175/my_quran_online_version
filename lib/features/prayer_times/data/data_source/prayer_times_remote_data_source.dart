import 'package:my_quran/features/prayer_times/data/model/prayer_times_model.dart';
import 'package:dio/dio.dart';

abstract class PrayerTimesRemoteDataSource {
  Future<PrayerResponseModel> getPrayerTimes({
    required double latitude,
    required double longitude,
    required String date,
  });
}

class PrayerTimesRemoteDataSourceImpl implements PrayerTimesRemoteDataSource {
  final Dio _dio;

  PrayerTimesRemoteDataSourceImpl(this._dio);

  @override
  Future<PrayerResponseModel> getPrayerTimes({
    required double latitude,
    required double longitude,
    required String date,
  }) async {
    final response = await _dio.get(
      'https://api.aladhan.com/v1/timings/$date',
      queryParameters: {
        'latitude': latitude,
        'longitude': longitude,
        'method': 3, // Defaulting to Muslim World League as per user's URL
      },
    );
    return PrayerResponseModel.fromJson(response.data);
  }
}
