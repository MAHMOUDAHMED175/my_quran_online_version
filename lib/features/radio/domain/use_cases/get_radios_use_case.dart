import 'package:my_quran/core/services/network/failure.dart';
import 'package:my_quran/features/radio/domain/entities/radio_entity.dart';
import 'package:my_quran/features/radio/domain/repositories/radio_repository.dart';
import 'package:dartz/dartz.dart';

class GetRadiosUseCase {
  final RadioRepository repository;

  GetRadiosUseCase(this.repository);

  Future<Either<Failure, List<RadioEntity>>> call() async {
    return await repository.getRadios();
  }
}
