import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../../../core/services/network/failure.dart';
import '../../domain/entities/search_quran_entity.dart';
import '../../domain/repository/search_quran_repository.dart';
import '../data_sources/search_quran_remote_data_source.dart';

class SearchQuranRepositoryImpl implements SearchQuranRepository {
  final SearchQuranRemoteDataSource _remoteDataSource;

  SearchQuranRepositoryImpl(this._remoteDataSource);

  @override
  Future<Either<Failure, SearchQuranEntity>> searchQuran(String text) async {
    try {
      final model = await _remoteDataSource.searchQuran(text);
      return Right(model.toEntity());
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDiorError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }
}
