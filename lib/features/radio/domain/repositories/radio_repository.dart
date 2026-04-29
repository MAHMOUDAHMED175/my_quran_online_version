import 'package:my_quran/core/services/network/failure.dart';
import 'package:my_quran/features/radio/domain/entities/radio_entity.dart';
import 'package:dartz/dartz.dart';

abstract class RadioRepository {
  Future<Either<Failure, List<RadioEntity>>> getRadios();
}
