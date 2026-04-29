import 'package:dartz/dartz.dart';
import '../../../../core/services/network/failure.dart';
import '../entities/search_quran_entity.dart';
import '../repositories/search_quran_repository.dart';

class GetSearchQuranUseCase {
  final SearchQuranRepository repository;

  GetSearchQuranUseCase(this.repository);

  Future<Either<Failure, SearchQuranEntity>> call(String text) async {
    return await repository.searchQuran(text);
  }
}
