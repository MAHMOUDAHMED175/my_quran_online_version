import 'package:my_quran/features/quran/data/model/quran_audio_model.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

abstract class QuranRemoteDataSource {
  Future<String> getQuranData();
  Future<String> getQuranTranslation();
  Future<String> getTajweedData(int surahNumber);
}

class QuranRemoteDataSourceImpl implements QuranRemoteDataSource {
  final Dio _dio;

  QuranRemoteDataSourceImpl(this._dio);

  @override
  Future<String> getQuranData() async {
    final response = await _dio.get(
      'https://api.alquran.cloud/v1/quran/ar.alafasy',
      options: Options(responseType: ResponseType.plain),
    );
    return response.data as String;
  }

  @override
  Future<String> getQuranTranslation() async {
    final response = await _dio.get(
      'https://api.alquran.cloud/v1/quran/en.asad',
      options: Options(responseType: ResponseType.plain),
    );
    return response.data as String;
  }

  @override
  Future<String> getTajweedData(int surahNumber) async {
    final response = await _dio.get(
      'https://api.quran.com/api/v4/quran/verses/uthmani_tajweed?chapter_number=$surahNumber',
      options: Options(responseType: ResponseType.plain),
    );
    return response.data as String;
  }
}
