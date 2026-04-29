import 'package:my_quran/core/services/network/failure.dart';
import 'package:my_quran/features/tafsir/data/data_sources/tafsir_remote_data_source.dart';
import 'package:my_quran/features/tafsir/domain/entities/tafsir_entities.dart';
import 'package:my_quran/features/tafsir/domain/repositories/tafsir_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class TafsirRepositoryImpl implements TafsirRepository {
  final TafsirRemoteDataSource remoteDataSource;

  TafsirRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, SurahTafsirEntity>> getSurahTafsir(
    int surahNumber,
  ) async {
    try {
      final model = await remoteDataSource.getSurahTafsir(surahNumber);
      return Right(model.toEntity());
    } on DioException catch (e) {
      return Left(ServerFailure.fromDiorError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
