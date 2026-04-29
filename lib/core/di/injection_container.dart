//
// register refactor بتتعمل مع البلوك لانه بيستدعى اكتر من مره

// registerlazy singiltone  دى للحاجه اللى بتستدعى مره واحده

import 'package:my_quran/core/app/app_cubit/cubit/app_cubit_cubit.dart';
import 'package:my_quran/core/app/upload_image/cubit/upload_image_cubit.dart';
import 'package:my_quran/core/app/upload_image/data_source/upload_image_data_source.dart';
import 'package:my_quran/core/app/upload_image/repo/upload_image_repo.dart';
import 'package:my_quran/core/services/network/api_service.dart';
import 'package:my_quran/core/services/network/dio_factory.dart';
import 'package:my_quran/core/services/youtube_service.dart';
import 'package:my_quran/features/media_content/data/data_sources/media_api_service.dart';
import 'package:my_quran/features/media_content/data/data_sources/media_remote_data_source.dart';
import 'package:my_quran/features/media_content/data/repository/media_repository_impl.dart';
import 'package:my_quran/features/media_content/domain/repository/media_repository.dart';
import 'package:my_quran/features/media_content/domain/use_cases/media_use_cases.dart';
import 'package:my_quran/features/media_content/data/service/video_download_service.dart';
import 'package:my_quran/features/media_content/presentation/logic/media_cubit.dart';
import 'package:my_quran/features/quran/data/data_sources/quran_remote_data_source.dart';
import 'package:my_quran/features/quran/data/repository/quran_repository_impl.dart';
import 'package:my_quran/features/quran/domain/repository/quran_repository.dart';
import 'package:my_quran/features/quran/domain/usecase/get_quran_data_usecase.dart';
import 'package:my_quran/features/quran/domain/usecase/get_tajweed_data_usecase.dart';
import 'package:my_quran/features/quran/presentation/cubit/quran_cubit.dart';
import 'package:my_quran/features/prayer_times/data/data_source/prayer_times_remote_data_source.dart';
import 'package:my_quran/features/prayer_times/data/repository/prayer_times_repository_impl.dart';
import 'package:my_quran/features/prayer_times/domain/repository/prayer_times_repository.dart';
import 'package:my_quran/features/prayer_times/presentation/cubit/prayer_times_cubit.dart';
import 'package:my_quran/features/quran/data/data_sources/search_quran_remote_data_source.dart';
import 'package:my_quran/features/quran/data/repository/search_quran_repository_impl.dart';
import 'package:my_quran/features/quran/domain/repository/search_quran_repository.dart';
import 'package:my_quran/features/quran/domain/usecase/get_search_quran_usecase.dart';
import 'package:my_quran/features/quran/presentation/cubit/search_quran_cubit.dart';
import 'package:my_quran/features/radio/data/data_sources/radio_remote_data_source.dart';
import 'package:my_quran/features/radio/data/repositories/radio_repository_impl.dart';
import 'package:my_quran/features/radio/domain/repositories/radio_repository.dart';
import 'package:my_quran/features/radio/domain/use_cases/get_radios_use_case.dart';
import 'package:my_quran/features/radio/presentation/logic/radio_cubit.dart';
import 'package:my_quran/features/tafsir/data/data_sources/tafsir_remote_data_source.dart';
import 'package:my_quran/features/tafsir/data/repositories/tafsir_repository_impl.dart';
import 'package:my_quran/features/tafsir/domain/repositories/tafsir_repository.dart';
import 'package:my_quran/features/tafsir/domain/use_cases/get_surah_tafsir_use_case.dart';
import 'package:my_quran/features/tafsir/presentation/logic/tafsir_cubit.dart';

// Articles
import 'package:my_quran/features/articles/data/data_source/articles_remote_data_source.dart';
import 'package:my_quran/features/articles/data/repository/articles_repository_impl.dart';
import 'package:my_quran/features/articles/domain/repository/articles_repository.dart';
import 'package:my_quran/features/articles/domain/use_cases/get_articles_use_case.dart';
import 'package:my_quran/features/articles/presentation/logic/articles_cubit.dart';

// Books
import 'package:my_quran/features/books/data/data_source/books_remote_data_source.dart';
import 'package:my_quran/features/books/data/repository/books_repository_impl.dart';
import 'package:my_quran/features/books/domain/repository/books_repository.dart';
import 'package:my_quran/features/books/domain/use_cases/get_books_use_case.dart';
import 'package:my_quran/features/books/presentation/model_view/book_cubit.dart';

// Khotab
import 'package:my_quran/features/khotab/data/data_source/khotab_remote_data_source.dart';
import 'package:my_quran/features/khotab/data/repository/khotab_repository_impl.dart';
import 'package:my_quran/features/khotab/domain/repository/khotab_repository.dart';
import 'package:my_quran/features/khotab/domain/use_cases/get_khotab_use_case.dart';
import 'package:my_quran/features/khotab/presentation/model_view/khotab_cubit.dart';

// Shared
import 'package:my_quran/features/hadith/data/data/apiServiceLesson.dart';

import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

final sl = GetIt.instance;

Future<void> setupInjector() async {
  await _initCore();
  await _initMedia();
  await _initQuran();
  await _initPrayerTimes();
  await _initRadio();
  await _initTafsir();
  await _initArticles();
  await _initBooks();
  await _initKhotab();
}

Future<void> _initCore() async {
  final navigatorKey = GlobalKey<NavigatorState>();

  sl
    ..registerFactory(AppCubit.new)
    ..registerLazySingleton(() => DioFactory.getDio())
    ..registerLazySingleton<ApiService>(() => ApiService(sl()))
    ..registerSingleton<GlobalKey<NavigatorState>>(navigatorKey)
    ..registerFactory(() => UploadImageCubit(sl()))
    ..registerLazySingleton(() => UploadImageRepo(sl()))
    ..registerLazySingleton(() => UploadImageDataSource(sl()))
    ..registerLazySingleton(() => ApiServiseLesson());
}

Future<void> _initMedia() async {
  sl
    ..registerLazySingleton(() => YouTubeService())
    ..registerLazySingleton(() => MediaApiService(sl()))
    ..registerLazySingleton<MediaRemoteDataSource>(
      () => MediaRemoteDataSourceImpl(sl(), sl()),
    )
    ..registerLazySingleton<MediaRepository>(() => MediaRepositoryImpl(sl()))
    ..registerLazySingleton(() => GetChannelUseCase(sl()))
    ..registerLazySingleton(() => GetChannelVideosUseCase(sl()))
    ..registerLazySingleton(() => GetChannelPlaylistsUseCase(sl()))
    ..registerLazySingleton(() => GetPlaylistVideosUseCase(sl()))
    ..registerLazySingleton(() => GetChannelMetadataUseCase(sl()))
    ..registerLazySingleton(() => VideoDownloadService())
    ..registerFactory(() => MediaCubit(sl(), sl(), sl(), sl(), sl()));
}

Future<void> _initQuran() async {
  sl
    ..registerLazySingleton<QuranRemoteDataSource>(
      () => QuranRemoteDataSourceImpl(sl()),
    )
    ..registerLazySingleton<QuranRepository>(() => QuranRepositoryImpl(sl()))
    ..registerLazySingleton(() => GetQuranDataUseCase(sl()))
    ..registerLazySingleton(() => GetTajweedDataUseCase(sl()))
    ..registerFactory(() => QuranCubit(sl(), sl()))
    ..registerLazySingleton<SearchQuranRemoteDataSource>(
      () => SearchQuranRemoteDataSourceImpl(sl()),
    )
    ..registerLazySingleton<SearchQuranRepository>(
      () => SearchQuranRepositoryImpl(sl()),
    )
    ..registerLazySingleton(() => GetSearchQuranUseCase(sl()))
    ..registerFactory(() => SearchQuranCubit(sl()));
}

Future<void> _initPrayerTimes() async {
  sl
    ..registerLazySingleton<PrayerTimesRemoteDataSource>(
      () => PrayerTimesRemoteDataSourceImpl(sl()),
    )
    ..registerLazySingleton<PrayerTimesRepository>(
      () => PrayerTimesRepositoryImpl(sl()),
    )
    ..registerFactory(() => PrayerTimesCubit(sl()));
}

Future<void> _initRadio() async {
  sl
    ..registerLazySingleton<RadioRemoteDataSource>(
      RadioRemoteDataSourceImpl.new,
    )
    ..registerLazySingleton<RadioRepository>(() => RadioRepositoryImpl(sl()))
    ..registerLazySingleton(() => GetRadiosUseCase(sl()))
    ..registerFactory(() => RadioCubit(sl()));
}

Future<void> _initTafsir() async {
  sl
    ..registerLazySingleton<TafsirRemoteDataSource>(
      () => TafsirRemoteDataSourceImpl(sl()),
    )
    ..registerLazySingleton<TafsirRepository>(() => TafsirRepositoryImpl(sl()))
    ..registerLazySingleton(() => GetSurahTafsirUseCase(sl()))
    ..registerFactory(() => TafsirCubit(sl()));
}

Future<void> _initArticles() async {
  sl
    ..registerLazySingleton<ArticlesRemoteDataSource>(
      () => ArticlesRemoteDataSourceImpl(sl()),
    )
    ..registerLazySingleton<ArticlesRepository>(
      () => ArticlesRepositoryImpl(sl()),
    )
    ..registerLazySingleton(() => GetArticlesUseCase(sl()))
    ..registerFactory(() => ArticlesCubit(sl()));
}

Future<void> _initBooks() async {
  sl
    ..registerLazySingleton<BooksRemoteDataSource>(
      () => BooksRemoteDataSourceImpl(sl()),
    )
    ..registerLazySingleton<BooksRepository>(() => BooksRepositoryImpl(sl()))
    ..registerLazySingleton(() => GetBooksUseCase(sl()))
    ..registerFactory(() => BookCubit(sl()));
}

Future<void> _initKhotab() async {
  sl
    ..registerLazySingleton<KhotabRemoteDataSource>(
      () => KhotabRemoteDataSourceImpl(sl()),
    )
    ..registerLazySingleton<KhotabRepository>(() => KhotabRepositoryImpl(sl()))
    ..registerLazySingleton(() => GetKhotabUseCase(sl()))
    ..registerFactory(() => KhotabCubit(sl()));
}
