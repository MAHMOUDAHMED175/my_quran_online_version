import 'package:my_quran/core/services/network/failure.dart';
import 'package:my_quran/features/radio/data/data_sources/radio_remote_data_source.dart';
import 'package:my_quran/features/radio/domain/entities/radio_entity.dart';
import 'package:my_quran/features/radio/domain/repositories/radio_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class RadioRepositoryImpl implements RadioRepository {
  final RadioRemoteDataSource _remoteDataSource;

  RadioRepositoryImpl(this._remoteDataSource);

  @override
  Future<Either<Failure, List<RadioEntity>>> getRadios() async {
    try {
      final response = await _remoteDataSource.getRadios();
      final List<RadioEntity> entities =
          response.radios?.map((model) => model.toEntity()).toList() ?? [];
      return right(entities);
    } catch (e) {
      if (e is DioException) {
        return left(ServerFailure.fromDiorError(e));
      } else {
        return left(ServerFailure(e.toString()));
      }
    }
  }
}
