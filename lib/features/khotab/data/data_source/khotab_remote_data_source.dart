import 'package:my_quran/features/khotab/data/model/khotab.dart';
import 'package:my_quran/features/hadith/data/data/apiServiceLesson.dart';

abstract class KhotabRemoteDataSource {
  Future<List<KhotabModel>> getKhotab({int page = 1});
}

class KhotabRemoteDataSourceImpl implements KhotabRemoteDataSource {
  final ApiServiseLesson apiService;

  KhotabRemoteDataSourceImpl(this.apiService);

  @override
  Future<List<KhotabModel>> getKhotab({int page = 1}) async {
    final response = await apiService.get(
      endpoints: '/paV29H2gm56kvLPy/main/khotab/ar/ar/$page/25/json',
    );
    final data = response['data'] as List;
    return data
        .map((json) => KhotabModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }
}
