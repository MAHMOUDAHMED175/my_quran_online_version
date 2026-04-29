import 'package:my_quran/features/khotab/domain/entity/khotab_entity.dart';
import 'package:my_quran/features/khotab/domain/repository/khotab_repository.dart';

class GetKhotabUseCase {
  final KhotabRepository repository;
  GetKhotabUseCase(this.repository);

  Future<List<KhotabEntity>> call({int page = 1}) =>
      repository.getKhotab(page: page);
}
