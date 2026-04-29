import 'package:my_quran/core/app/app_cubit/cubit/app_cubit_cubit.dart';
import 'package:my_quran/core/app/connectivity_controller.dart';
import 'package:my_quran/core/di/injection_container.dart';
import 'package:my_quran/core/routes/app_routes.dart';
import 'package:my_quran/features/books/presentation/model_view/book_cubit.dart';
import 'package:my_quran/features/hadith/presentation/model_view/HadithsCubit.dart';
import 'package:my_quran/features/hadith_book/presentation/model_view/BooksHadithsCubit.dart';
import 'package:my_quran/features/khotab/presentation/model_view/khotab_cubit.dart';
import 'package:my_quran/features/media_content/presentation/logic/media_cubit.dart';
import 'package:my_quran/l10n/app_localizations.dart';
import 'package:my_quran/features/quran/presentation/cubit/quran_cubit.dart';
import 'package:my_quran/features/articles/presentation/logic/articles_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:overlay_support/overlay_support.dart';

class MyQuran extends StatelessWidget {
  const MyQuran({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      child: MultiBlocProvider(
        providers: [
          BlocProvider(create: (context) => BookHadithsCubit()),
          BlocProvider(create: (context) => HadithsCubit()),
          BlocProvider(
            create: (context) => MediaCubit(sl(), sl(), sl(), sl(), sl()),
          ),
          BlocProvider(create: (BuildContext context) => sl<KhotabCubit>()),
          BlocProvider(create: (BuildContext context) => sl<BookCubit>()),
          BlocProvider(create: (BuildContext context) => sl<ArticlesCubit>()),
          BlocProvider(create: (context) => sl<QuranCubit>()),
          BlocProvider(create: (context) => AppCubit()),
        ],
        child: BlocBuilder<AppCubit, AppCubitState>(
          builder: (context, state) {
            final cubit = context.read<AppCubit>();
            return OverlaySupport.global(
              child: MaterialApp(
                navigatorKey: sl<GlobalKey<NavigatorState>>(),
                title: 'OurClothes',
                // theme: ThemeData(),
                // debugShowCheckedModeBanner: EnvVariable.instance.debugMode,
                debugShowCheckedModeBanner: false,
                onGenerateRoute: AppRoutes.onGenerateRoute,
                initialRoute: AppRoutes.splashScreen,

                supportedLocales: AppLocalizations.supportedLocales,
                localizationsDelegates: AppLocalizations.localizationsDelegates,
                locale: Locale(cubit.currentLangCode),
                theme: ThemeData(
                  fontFamily: cubit.currentFontFamily,
                  // you can add other theming here if needed (colors, etc.)
                ),

                // localeResolutionCallback:
                //     AppLocalizationsSetup.localeResolutionCallback,
                builder: (context, child) {
                  return GestureDetector(
                    onDoubleTap: () {
                      FocusManager.instance.primaryFocus!.unfocus();
                    },
                    child: Scaffold(
                      body: Builder(
                        builder: (context) {
                          ConnectivityController.instance.init();
                          return child!;
                        },
                      ),
                    ),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
