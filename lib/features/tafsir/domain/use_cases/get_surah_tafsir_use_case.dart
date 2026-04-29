import 'package:my_quran/core/services/network/failure.dart';
import 'package:my_quran/features/tafsir/domain/entities/tafsir_entities.dart';
import 'package:my_quran/features/tafsir/domain/repositories/tafsir_repository.dart';
import 'package:dartz/dartz.dart';

class GetSurahTafsirUseCase {
  final TafsirRepository repository;

  GetSurahTafsirUseCase(this.repository);

  Future<Either<Failure, SurahTafsirEntity>> call(int surahNumber) {
    return repository.getSurahTafsir(surahNumber);
  }
}
