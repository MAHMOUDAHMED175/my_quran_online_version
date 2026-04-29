import 'package:my_quran/features/khotab/domain/entity/khotab_entity.dart';
import 'package:my_quran/features/khotab/domain/repository/khotab_repository.dart';
import 'package:my_quran/features/khotab/data/data_source/khotab_remote_data_source.dart';

class KhotabRepositoryImpl implements KhotabRepository {
  final KhotabRemoteDataSource remoteDataSource;

  KhotabRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<KhotabEntity>> getKhotab({int page = 1}) async {
    final models = await remoteDataSource.getKhotab(page: page);
    return models.map((model) => model.toEntity()).toList();
  }
}
