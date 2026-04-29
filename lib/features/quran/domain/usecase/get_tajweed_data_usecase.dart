import 'package:my_quran/core/services/network/failure.dart';
import 'package:my_quran/features/quran/domain/entities/tajweed_entities.dart';
import 'package:my_quran/features/quran/domain/repository/quran_repository.dart';
import 'package:dartz/dartz.dart';

class GetTajweedDataUseCase {
  final QuranRepository repository;

  GetTajweedDataUseCase(this.repository);

  Future<Either<Failure, TajweedResponseEntity>> call(int surahNumber) async {
    return await repository.getTajweedData(surahNumber);
  }
}
