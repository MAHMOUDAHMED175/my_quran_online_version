import 'package:my_quran/core/services/network/failure.dart';
import 'package:my_quran/features/tafsir/domain/entities/tafsir_entities.dart';
import 'package:dartz/dartz.dart';

abstract class TafsirRepository {
  Future<Either<Failure, SurahTafsirEntity>> getSurahTafsir(int surahNumber);
}
