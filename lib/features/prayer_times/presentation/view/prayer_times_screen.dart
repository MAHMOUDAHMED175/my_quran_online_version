import 'package:my_quran/core/di/injection_container.dart';
import 'package:my_quran/core/style/colors/colors_manager.dart';
import 'package:my_quran/core/style/fonts/styles.dart';
import 'package:my_quran/features/prayer_times/presentation/cubit/prayer_times_cubit.dart';
import 'package:my_quran/features/prayer_times/presentation/cubit/prayer_times_state.dart';
import 'package:my_quran/features/prayer_times/presentation/widgets/date_header.dart';
import 'package:my_quran/features/prayer_times/presentation/widgets/next_prayer_card.dart';
import 'package:my_quran/features/prayer_times/presentation/widgets/prayer_time_item.dart';
import 'package:my_quran/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PrayerTimesScreen extends StatelessWidget {
  const PrayerTimesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<PrayerTimesCubit>()..getPrayerTimes(),
      child: Scaffold(
        backgroundColor: ColorsManger.whiteGreen,
        appBar: AppBar(
          backgroundColor: ColorsManger.mainColor,
          title: Text(
            AppLocalizations.of(context)!.prayer_times,
            style: TextStyles.white20w700(context),
          ),
          centerTitle: true,
        ),
        body: BlocBuilder<PrayerTimesCubit, PrayerTimesState>(
          builder: (context, state) {
            return state.maybeWhen(
              loading: () => const Center(child: CircularProgressIndicator()),
              loadingLocation: () => Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const CircularProgressIndicator(),
                    const SizedBox(height: 16),
                    Text(AppLocalizations.of(context)!.fetching_location),
                  ],
                ),
              ),
              loaded: (prayerData, locationName) {
                final timings = prayerData.data.timings;
                final now = DateTime.now();
                DateTime parseTime(String timeStr) {
                  final parts = timeStr.split(':');
                  return DateTime(
                    now.year,
                    now.month,
                    now.day,
                    int.parse(parts[0]),
                    int.parse(parts[1]),
                  );
                }

                final prayers = [
                  {'name': 'Fajr', 'time': parseTime(timings.fajr)},
                  {'name': 'Dhuhr', 'time': parseTime(timings.dhuhr)},
                  {'name': 'Asr', 'time': parseTime(timings.asr)},
                  {'name': 'Maghrib', 'time': parseTime(timings.maghrib)},
                  {'name': 'Isha', 'time': parseTime(timings.isha)},
                ];

                String nextName = '';
                for (var prayer in prayers) {
                  if ((prayer['time'] as DateTime).isAfter(now)) {
                    nextName = prayer['name'] as String;
                    break;
                  }
                }
                if (nextName == '') nextName = 'Fajr';

                return SingleChildScrollView(
                  padding: EdgeInsets.all(20.w),
                  child: Column(
                    children: [
                      DateHeader(date: prayerData.data.date),
                      if (locationName != null) ...[
                        SizedBox(height: 8.h),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.location_on_rounded,
                              color: ColorsManger.mainColor,
                              size: 16.sp,
                            ),
                            SizedBox(width: 4.w),
                            Text(
                              locationName,
                              style: TextStyles.black14w500(context).copyWith(
                                color: ColorsManger.mainColor,
                                fontFamily: 'Cairo',
                              ),
                            ),
                          ],
                        ),
                      ],
                      SizedBox(height: 25.h),
                      NextPrayerCard(prayerData: prayerData),
                      SizedBox(height: 25.h),
                      PrayerTimeItem(
                        name: AppLocalizations.of(context)!.fajr,
                        time: timings.fajr,
                        icon: Icons.wb_twilight_rounded,
                        isNext: nextName == 'Fajr',
                      ),
                      PrayerTimeItem(
                        name: AppLocalizations.of(context)!.sunrise,
                        time: timings.sunrise,
                        icon: Icons.wb_sunny_outlined,
                      ),
                      PrayerTimeItem(
                        name: AppLocalizations.of(context)!.dhuhr,
                        time: timings.dhuhr,
                        icon: Icons.wb_sunny_rounded,
                        isNext: nextName == 'Dhuhr',
                      ),
                      PrayerTimeItem(
                        name: AppLocalizations.of(context)!.asr,
                        time: timings.asr,
                        icon: Icons.cloud_queue_rounded,
                        isNext: nextName == 'Asr',
                      ),
                      PrayerTimeItem(
                        name: AppLocalizations.of(context)!.maghrib,
                        time: timings.maghrib,
                        icon: Icons.wb_twilight_outlined,
                        isNext: nextName == 'Maghrib',
                      ),
                      PrayerTimeItem(
                        name: AppLocalizations.of(context)!.isha,
                        time: timings.isha,
                        icon: Icons.nightlight_round,
                        isNext: nextName == 'Isha',
                      ),
                    ],
                  ),
                );
              },
              error: (message) => Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(message),
                    SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () =>
                          context.read<PrayerTimesCubit>()..getPrayerTimes(),
                      child: Text(AppLocalizations.of(context)!.retry),
                    ),
                  ],
                ),
              ),
              orElse: () => const SizedBox.shrink(),
            );
          },
        ),
      ),
    );
  }
}
