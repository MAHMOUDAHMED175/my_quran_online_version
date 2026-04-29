import 'dart:convert';
import 'package:dio/dio.dart';
import '../models/search_quran_model.dart';

abstract class SearchQuranRemoteDataSource {
  Future<SearchQuranModel> searchQuran(String text);
}

class SearchQuranRemoteDataSourceImpl implements SearchQuranRemoteDataSource {
  final Dio _dio;

  SearchQuranRemoteDataSourceImpl(this._dio);

  @override
  Future<SearchQuranModel> searchQuran(String text) async {
    try {
      final response = await _dio.get(
        'https://api.quran.com/api/v4/search',
        queryParameters: {'q': text, 'language': 'ar', 'size': 20},
        options: Options(
          receiveTimeout: const Duration(seconds: 60),
          sendTimeout: const Duration(seconds: 60),
        ),
      );

      if (response.statusCode != 200) {
        throw DioException(
          requestOptions: response.requestOptions,
          response: response,
          type: DioExceptionType.badResponse,
        );
      }

      final data = response.data;

      // Check for HTML response (usually happens on server errors/redirects)
      if (data is String &&
          (data.contains('<!DOCTYPE html>') || data.contains('<html'))) {
        throw DioException(
          requestOptions: response.requestOptions,
          response: response,
          message:
              'Server returned HTML instead of JSON. The service might be temporarily unavailable or requires authentication.',
          type: DioExceptionType.badResponse,
        );
      }

      try {
        if (data is String) {
          return SearchQuranModel.fromJson(
            jsonDecode(data) as Map<String, dynamic>,
          );
        } else {
          return SearchQuranModel.fromJson(data as Map<String, dynamic>);
        }
      } catch (e) {
        throw DioException(
          requestOptions: response.requestOptions,
          response: response,
          message: 'Failed to parse JSON response: $e',
          type: DioExceptionType.badResponse,
        );
      }
    } catch (e) {
      rethrow;
    }
  }
}
