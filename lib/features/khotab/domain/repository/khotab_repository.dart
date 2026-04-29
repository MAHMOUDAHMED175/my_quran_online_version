import 'package:my_quran/features/khotab/domain/entity/khotab_entity.dart';

abstract class KhotabRepository {
  Future<List<KhotabEntity>> getKhotab({int page = 1});
}
