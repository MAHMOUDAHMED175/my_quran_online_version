import 'package:my_quran/core/routes/app_routes.dart';
import 'package:my_quran/core/style/colors/colors_manager.dart';
import 'package:my_quran/core/style/fonts/styles.dart';
import 'package:my_quran/features/home/presentation/widgets/build_last_read_card_widget.dart';
import 'package:my_quran/features/home/presentation/widgets/feature_card.dart';
import 'package:my_quran/features/quran/data/service/quran_bookmark_service.dart';
import 'package:my_quran/features/quran/presentation/cubit/quran_cubit.dart';
import 'package:my_quran/features/quran/presentation/cubit/quran_state.dart';
import 'package:my_quran/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:animate_do/animate_do.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Map<String, dynamic>? _lastRead;

  @override
  void initState() {
    super.initState();
    _loadLastRead();
  }

  Future<void> _loadLastRead() async {
    final lastRead = await QuranBookmarkService.getLastRead();
    if (mounted) {
      setState(() {
        _lastRead = lastRead;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManger.whiteGreen,
      body: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            // Header Section
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.all(20.w),
                child: FadeInDown(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppLocalizations.of(context)!.assalamu_alaikum,
                        style: TextStyles.grey14w400(context),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        AppLocalizations.of(context)!.user_name_placeholder,
                        style: TextStyles.black24w700(context),
                      ),
                      SizedBox(height: 20.h),
                      // Last Read Card
                      BlocBuilder<QuranCubit, QuranState>(
                        builder: (context, state) {
                          return buildLastReadCard(
                            context,
                            bookmark: _lastRead,
                            onContinueReading: () {
                              if (_lastRead != null) {
                                state.maybeWhen(
                                  loaded: (quranData) {
                                    final surahIndex = _lastRead!['surahIndex'];
                                    final ayahIndex = _lastRead!['ayahIndex'];
                                    if (surahIndex <
                                        quranData.data.surahs.length) {
                                      Navigator.pushNamed(
                                        context,
                                        AppRoutes.surahDetailsScreen,
                                        arguments: {
                                          'surah':
                                              quranData.data.surahs[surahIndex],
                                          'initialAyahIndex': ayahIndex,
                                        },
                                      ).then((_) => _loadLastRead());
                                    }
                                  },
                                  orElse: () {
                                    // If Quran not loaded, go to main screen first or show error
                                    Navigator.pushNamed(
                                      context,
                                      AppRoutes.quranMainScreen,
                                    );
                                  },
                                );
                              }
                            },
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Features Grid
            SliverPadding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              sliver: SliverGrid(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 15.w,
                  mainAxisSpacing: 15.h,
                  childAspectRatio: 1.1,
                ),
                delegate: SliverChildListDelegate([
                  FadeInUp(
                    delay: const Duration(milliseconds: 100),
                    child: FeatureCard(
                      title: AppLocalizations.of(context)!.holy_quran,
                      icon: Icons.menu_book_rounded,
                      color: ColorsManger.mainColor,
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          AppRoutes.quranMainScreen,
                        ).then((_) => _loadLastRead());
                      },
                    ),
                  ),

                  FadeInUp(
                    delay: const Duration(milliseconds: 200),
                    child: FeatureCard(
                      title: AppLocalizations.of(context)!.prayer_times,
                      icon: Icons.access_time_rounded,
                      color: Colors.orange,
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          AppRoutes.prayerTimesScreen,
                        );
                      },
                    ),
                  ),
                  FadeInUp(
                    delay: const Duration(milliseconds: 300),
                    child: FeatureCard(
                      title: AppLocalizations.of(context)!.azkar,
                      icon: Icons.wb_sunny_rounded,
                      color: Colors.green,
                      onTap: () {
                        Navigator.pushNamed(context, AppRoutes.azkarScreen);
                      },
                    ),
                  ),
                  FadeInUp(
                    delay: const Duration(milliseconds: 400),
                    child: FeatureCard(
                      title: AppLocalizations.of(context)!.qibla,
                      icon: Icons.explore_rounded,
                      color: Colors.brown,
                      onTap: () {
                        Navigator.pushNamed(context, AppRoutes.qiblaScreen);
                      },
                    ),
                  ),
                  FadeInUp(
                    delay: const Duration(milliseconds: 500),
                    child: FeatureCard(
                      title: AppLocalizations.of(context)!.search,
                      icon: Icons.search_rounded,
                      color: Colors.blue,
                      onTap: () {
                        Navigator.pushNamed(context, AppRoutes.searchScreen);
                      },
                    ),
                  ),

                  FadeInUp(
                    delay: const Duration(milliseconds: 600),
                    child: FeatureCard(
                      title: AppLocalizations.of(context)!.names_allah,
                      icon: Icons.mosque_sharp,
                      color: Colors.grey,
                      onTap: () {
                        Navigator.pushNamed(context, AppRoutes.asmaAllahScreen);
                      },
                    ),
                  ),
                  FadeInUp(
                    delay: const Duration(milliseconds: 700),
                    child: FeatureCard(
                      title: AppLocalizations.of(context)!.hadiths,
                      icon: Icons.menu_book_rounded,
                      color: ColorsManger.mainColor,
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          AppRoutes.booksHadithsScreen,
                        );
                      },
                    ),
                  ),

                  FadeInUp(
                    delay: const Duration(milliseconds: 800),
                    child: FeatureCard(
                      title: AppLocalizations.of(context)!.books,
                      icon: Icons.menu_book_rounded,
                      color: ColorsManger.mainColor,
                      onTap: () {
                        Navigator.pushNamed(context, AppRoutes.booksScreen);
                      },
                    ),
                  ),
                  FadeInUp(
                    delay: const Duration(milliseconds: 800),
                    child: FeatureCard(
                      title: AppLocalizations.of(context)!.articles,
                      icon: Icons.menu_book_rounded,
                      color: ColorsManger.mainColor,
                      onTap: () {
                        Navigator.pushNamed(context, AppRoutes.articlesScreen);
                      },
                    ),
                  ),
                  FadeInUp(
                    delay: const Duration(milliseconds: 900),
                    child: FeatureCard(
                      title: AppLocalizations.of(context)!.khutab,
                      icon: Icons.menu_book_rounded,
                      color: ColorsManger.mainColor,
                      onTap: () {
                        Navigator.pushNamed(context, AppRoutes.khotabScreen);
                      },
                    ),
                  ),

                  FadeInUp(
                    delay: const Duration(milliseconds: 1000),
                    child: FeatureCard(
                      title: AppLocalizations.of(context)!.islamic_content,
                      icon: Icons.video_library_rounded,
                      color: Colors.purple,
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          AppRoutes.mediaContentScreen,
                        );
                      },
                    ),
                  ),
                  FadeInUp(
                    delay: const Duration(milliseconds: 1100),
                    child: FeatureCard(
                      title: AppLocalizations.of(context)!.radio,
                      icon: Icons.radio_rounded,
                      color: ColorsManger.mainColor,
                      onTap: () {
                        Navigator.pushNamed(context, AppRoutes.radioScreen);
                      },
                    ),
                  ),
                  FadeInUp(
                    delay: const Duration(milliseconds: 1200),
                    child: FeatureCard(
                      title: AppLocalizations.of(context)!.settings,
                      icon: Icons.settings_rounded,
                      color: Colors.grey,
                      onTap: () {
                        Navigator.pushNamed(context, AppRoutes.settingsScreen);
                      },
                    ),
                  ),
                ]),
              ),
            ),

            SliverToBoxAdapter(child: SizedBox(height: 20.h)),
          ],
        ),
      ),
    );
  }
}
