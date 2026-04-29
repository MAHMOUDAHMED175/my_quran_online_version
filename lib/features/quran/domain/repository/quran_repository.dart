import 'package:my_quran/core/services/network/failure.dart';
import 'package:my_quran/features/quran/domain/entities/quran_entities.dart';
import 'package:my_quran/features/quran/domain/entities/tajweed_entities.dart';
import 'package:dartz/dartz.dart';

abstract class QuranRepository {
  Future<Either<Failure, QuranResponseEntity>> getQuranData();
  Future<Either<Failure, TajweedResponseEntity>> getTajweedData(int surahNumber);
}
