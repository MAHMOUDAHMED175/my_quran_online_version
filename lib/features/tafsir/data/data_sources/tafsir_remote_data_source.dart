import 'package:my_quran/features/tafsir/data/models/tafsir_model.dart';
import 'package:dio/dio.dart';

abstract class TafsirRemoteDataSource {
  Future<SurahTafsirModel> getSurahTafsir(int surahNumber);
}

class TafsirRemoteDataSourceImpl implements TafsirRemoteDataSource {
  final Dio dio;

  TafsirRemoteDataSourceImpl(this.dio);

  @override
  Future<SurahTafsirModel> getSurahTafsir(int surahNumber) async {
    final response = await dio.get(
      "https://cdn.jsdelivr.net/gh/spa5k/tafsir_api@main/tafsir/ar-tafsir-muyassar/$surahNumber.json",
    );

    if (response.statusCode == 200) {
      return SurahTafsirModel.fromJson(response.data);
    } else {
      throw DioException(
        requestOptions: response.requestOptions,
        response: response,
        type: DioExceptionType.badResponse,
      );
    }
  }
}
