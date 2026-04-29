import 'package:dartz/dartz.dart';
import '../../../../core/services/network/failure.dart';
import '../entities/search_quran_entity.dart';

abstract class SearchQuranRepository {
  Future<Either<Failure, SearchQuranEntity>> searchQuran(String text);
}
