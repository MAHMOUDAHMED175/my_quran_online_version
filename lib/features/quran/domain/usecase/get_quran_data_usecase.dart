import 'package:my_quran/core/services/network/failure.dart';
import 'package:my_quran/features/quran/domain/entities/quran_entities.dart';
import 'package:my_quran/features/quran/domain/repository/quran_repository.dart';
import 'package:dartz/dartz.dart';

class GetQuranDataUseCase {
  final QuranRepository repository;

  GetQuranDataUseCase(this.repository);

  Future<Either<Failure, QuranResponseEntity>> call() async {
    return await repository.getQuranData();
  }
}
