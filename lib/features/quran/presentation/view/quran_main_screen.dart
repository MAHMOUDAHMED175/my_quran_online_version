import 'package:my_quran/core/routes/app_routes.dart';
import 'package:my_quran/core/style/colors/colors_manager.dart';
import 'package:my_quran/core/style/fonts/styles.dart';
import 'package:my_quran/features/quran/domain/entities/quran_entities.dart';
import 'package:my_quran/l10n/app_localizations.dart';
import 'package:my_quran/features/quran/presentation/cubit/quran_cubit.dart';
import 'package:my_quran/features/quran/presentation/cubit/quran_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class QuranMainScreen extends StatefulWidget {
  const QuranMainScreen({super.key});

  @override
  State<QuranMainScreen> createState() => _QuranMainScreenState();
}

class _QuranMainScreenState extends State<QuranMainScreen> {
  @override
  void initState() {
    super.initState();
    final quranCubit = context.read<QuranCubit>();
    quranCubit.state.maybeWhen(
      loaded: (_) {},
      orElse: () => quranCubit.fetchQuranData(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: ColorsManger.whiteGreen,
        appBar: AppBar(
          backgroundColor: ColorsManger.mainColor,
          title: Text(
            AppLocalizations.of(context)!.holy_quran,
            style: TextStyles.white20w700(context),
          ),
          centerTitle: true,
          actions: [
            IconButton(
              onPressed: () {
                Navigator.pushNamed(context, AppRoutes.searchScreen);
              },
              icon: const Icon(Icons.search, color: Colors.white),
            ),
          ],
        ),
        body: _buildSurahList(context),
      ),
    );
  }

  Widget _buildSurahList(BuildContext context) {
    return BlocBuilder<QuranCubit, QuranState>(
      builder: (context, state) {
        return state.maybeWhen(
          loading: () => const Center(child: CircularProgressIndicator()),
          loaded: (quranData) {
            final surahs = quranData.data.surahs;
            return ListView.builder(
              padding: EdgeInsets.all(16.w),
              itemCount: surahs.length,
              itemBuilder: (context, index) {
                return _SurahTile(surah: surahs[index]);
              },
            );
          },
          error: (message) => Center(child: Text(message)),
          orElse: () => const SizedBox.shrink(),
        );
      },
    );
  }
}

class _SurahTile extends StatelessWidget {
  final SurahEntity surah;
  const _SurahTile({required this.surah});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          AppRoutes.surahDetailsScreen,
          arguments: {'surah': surah},
        );
      },
      child: Container(
        margin: EdgeInsets.only(bottom: 12.h),
        padding: EdgeInsets.all(16.w),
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
        child: Row(
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 40.sp,
                  height: 40.sp,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: ColorsManger.mainColor.withOpacity(.05),
                    border: Border.all(color: ColorsManger.mainColor, width: 1),
                  ),
                ),
                Text(
                  surah.number.toString(),
                  style: TextStyles.black12w500(context).copyWith(
                    fontWeight: FontWeight.bold,
                    color: ColorsManger.mainColor,
                  ),
                ),
              ],
            ),
            SizedBox(width: 16.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    surah.englishName,
                    style: TextStyles.black16w700(context),
                  ),
                  Text(
                    '${AppLocalizations.of(context)!.ayah_count_label} ' +
                        '( ${surah.ayahs.last.numberInSurah.toString()} )' +
                        ' ${surah.revelationType == 'Meccan' ? AppLocalizations.of(context)!.meccan : AppLocalizations.of(context)!.medinan}',
                    style: TextStyles.grey12w400(context),
                  ),
                ],
              ),
            ),
            Text(
              surah.name.replaceAll(RegExp(r'سُورَةُ\s*'), ''),
              style: TextStyles.black24w700(
                context,
              ).copyWith(fontFamily: 'Amiri', color: ColorsManger.mainColor),
            ),
          ],
        ),
      ),
    );
  }
}
