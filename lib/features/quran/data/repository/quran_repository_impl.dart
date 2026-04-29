import 'dart:convert';
import 'package:my_quran/core/services/network/failure.dart';
import 'package:my_quran/features/quran/data/data_sources/quran_remote_data_source.dart';
import 'package:my_quran/features/quran/data/mapper/quran_mapper.dart';
import 'package:my_quran/features/quran/data/model/quran_audio_model.dart';
import 'package:my_quran/features/quran/domain/entities/quran_entities.dart';
import 'package:my_quran/features/quran/domain/entities/tajweed_entities.dart';
import 'package:my_quran/features/quran/domain/repository/quran_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class QuranRepositoryImpl implements QuranRepository {
  final QuranRemoteDataSource _remoteDataSource;

  QuranRepositoryImpl(this._remoteDataSource);

  @override
  Future<Either<Failure, QuranResponseEntity>> getQuranData() async {
    try {
      final responseFuture = _remoteDataSource.getQuranData();
      final translationFuture = _remoteDataSource.getQuranTranslation();

      final results = await Future.wait([responseFuture, translationFuture]);
      final rawQuran = results[0];
      final rawTranslation = results[1];

      // Perform all heavy lifting (JSON decode + mapping) in background
      final quranData = await compute(_heavyParsingAndMapping, {
        'quran': rawQuran,
        'translation': rawTranslation,
      });

      return Right(quranData);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDiorError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, TajweedResponseEntity>> getTajweedData(int surahNumber) async {
    try {
      final rawData = await _remoteDataSource.getTajweedData(surahNumber);
      final tajweedData = await compute(_parseTajweedData, rawData);
      return Right(tajweedData);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDiorError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }
}

// Top-level function for compute to avoid capturing any state
QuranResponseEntity _heavyParsingAndMapping(Map<String, String> data) {
  final quranJson = jsonDecode(data['quran']!) as Map<String, dynamic>;
  final transJson = jsonDecode(data['translation']!) as Map<String, dynamic>;

  final quranResponse = QuranResponse.fromJson(quranJson);
  final translationResponse = QuranResponse.fromJson(transJson);

  return quranResponse.toEntity(translationResponse: translationResponse);
}

// Top-level function for Tajweed parsing
TajweedResponseEntity _parseTajweedData(String data) {
  final json = jsonDecode(data) as Map<String, dynamic>;
  final versesJson = json['verses'] as List<dynamic>;
  final verses = versesJson
      .map(
        (v) => TajweedVerseEntity(
          id: v['id'] as int,
          verseKey: v['verse_key'] as String,
          textUthmaniTajweed: v['text_uthmani_tajweed'] as String,
        ),
      )
      .toList();
  final meta = TajweedMetaEntity(
    filters: json['meta']['filters'] as Map<String, dynamic>,
  );
  return TajweedResponseEntity(verses: verses, meta: meta);
}
