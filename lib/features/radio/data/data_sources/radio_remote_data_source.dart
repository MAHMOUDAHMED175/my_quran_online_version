import 'dart:convert';
import 'package:my_quran/core/services/network/dio_factory.dart';
import 'package:my_quran/features/radio/data/models/radio_model.dart';
import 'package:dio/dio.dart';

abstract class RadioRemoteDataSource {
  Future<RadioResponseModel> getRadios();
}

class RadioRemoteDataSourceImpl implements RadioRemoteDataSource {
  @override
  Future<RadioResponseModel> getRadios() async {
    final dio = DioFactory.getDio();
    final response = await dio.get('https://data-rosy.vercel.app/radio.json');
    
    if (response.statusCode == 200) {
      if (response.data is String) {
        return RadioResponseModel.fromJson(jsonDecode(response.data as String));
      }
      return RadioResponseModel.fromJson(response.data as Map<String, dynamic>);
    } else {
      throw Exception('Failed to load radios');
    }
  }
}
