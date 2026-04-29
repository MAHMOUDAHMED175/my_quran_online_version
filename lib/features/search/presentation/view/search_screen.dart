import 'package:my_quran/core/di/injection_container.dart';
import 'package:my_quran/core/routes/app_routes.dart';
import 'package:my_quran/core/style/colors/colors_manager.dart';
import 'package:my_quran/core/style/fonts/styles.dart';
import 'package:my_quran/features/quran/presentation/cubit/quran_cubit.dart';
import 'package:my_quran/features/quran/domain/entities/search_quran_entity.dart';
import 'package:my_quran/features/quran/presentation/cubit/search_quran_cubit.dart';
import 'package:my_quran/features/quran/presentation/cubit/search_quran_state.dart';
import 'package:my_quran/features/quran/presentation/widgets/search_ayah_widget.dart';
import 'package:my_quran/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<SearchQuranCubit>(),
      child: Builder(
        builder: (context) {
          return Scaffold(
            backgroundColor: ColorsManger.whiteGreen,
            appBar: AppBar(
              backgroundColor: ColorsManger.mainColor,
              title: Text(
                AppLocalizations.of(context)!.search,
                style: TextStyles.white20w700(context),
              ),
              centerTitle: true,
              elevation: 0,
            ),
            body: Column(
              children: [
                _buildSearchField(context),
                Expanded(child: _buildSearchResults()),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildSearchField(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(20.w),
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: TextField(
        controller: _searchController,
        decoration: InputDecoration(
          hintText: AppLocalizations.of(context)!.search_hint,
          hintStyle: TextStyles.grey14w400(context),
          border: InputBorder.none,
          suffixIcon: Icon(Icons.search_rounded, color: ColorsManger.mainColor),
        ),
        onSubmitted: (val) {
          if (val.trim().isNotEmpty) {
            context.read<SearchQuranCubit>().searchQuran(val.trim());
          }
        },
      ),
    );
  }

  Widget _buildSearchResults() {
    return BlocBuilder<SearchQuranCubit, SearchQuranState>(
      builder: (context, state) {
        return state.when(
          initial: () => _buildEmptyState(
            AppLocalizations.of(context)!.search_start_msg,
            Icons.search_rounded,
          ),
          loading: () => const Center(child: CircularProgressIndicator()),
          success: (searchQuranEntity) {
            if (searchQuranEntity.results.isEmpty) {
              return _buildEmptyState(
                AppLocalizations.of(context)!.no_search_results,
                Icons.search_off_rounded,
              );
            }
            return ListView.separated(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
              itemCount: searchQuranEntity.results.length,
              separatorBuilder: (context, index) => SizedBox(height: 16.h),
              itemBuilder: (context, index) {
                final result = searchQuranEntity.results[index];
                return SearchAyahWidget(
                  ayah: result,
                  onTap: () => _navigateToSurah(context, result),
                );
              },
            );
          },
          error: (message) => _buildEmptyState(
            message,
            Icons.error_outline_rounded,
          ),
        );
      },
    );
  }

  Widget _buildEmptyState(String message, IconData icon) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 80.sp, color: ColorsManger.grey.withOpacity(0.3)),
          SizedBox(height: 16.h),
          Text(message, style: TextStyles.grey16w400(context)),
        ],
      ),
    );
  }

  void _navigateToSurah(BuildContext context, SearchAyahEntity result) {
    final quranState = context.read<QuranCubit>().state;
    quranState.maybeWhen(
      loaded: (quranData) {
        final surahs = quranData.data.surahs;
        // Result surahIndex is normally 1-based or 0-based depending on API.
        // Let's check how many surahs we have and find the right one.
        // In the data, surahIndex 2 corresponds to البقرة based on prompt example [2:85]
        // But in standard Quran, Al-Fatihah is 1, Al-Baqarah is 2.
        final surah = surahs.firstWhere(
          (s) => s.number == result.surahIndex,
          orElse: () => surahs[result.surahIndex - 1], // fallback
        );

        Navigator.pushNamed(
          context,
          AppRoutes.surahDetailsScreen,
          arguments: {
            'surah': surah,
            'initialAyahIndex': result.ayahIndex - 1, // 0-based internal index
          },
        );
      },
      orElse: () {
        // Handle case where Quran data is not loaded yet
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context)!.wait_loading_quran),
          ),
        );
      },
    );
  }
}
