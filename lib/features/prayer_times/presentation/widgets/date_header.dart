import 'package:my_quran/core/style/colors/colors_manager.dart';
import 'package:my_quran/core/style/fonts/styles.dart';
import 'package:my_quran/features/prayer_times/domain/entities/prayer_times_entity.dart';
import 'package:my_quran/features/prayer_times/presentation/widgets/calendar_bottom_sheet.dart';
import 'package:my_quran/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

class DateHeader extends StatelessWidget {
  final PrayerDateEntity? date;
  const DateHeader({super.key, this.date});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();

    return GestureDetector(
      onTap: () => _openCalendar(context),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: Column(
          children: [
            Text(
              date?.gregorian.date ??
                  DateFormat('EEEE, d MMMM yyyy', Localizations.localeOf(context).languageCode).format(now),
              style: TextStyles.black16w700(context),
            ),
            SizedBox(height: 4.h),
            Text(
              date != null
                  ? '${date!.hijri.day} ${date!.hijri.month.en} ${date!.hijri.year} ${AppLocalizations.of(context)!.hijri_suffix}'
                  : '',
              style: TextStyles.black14w500(
                context,
              ).copyWith(color: ColorsManger.grey),
            ),
          ],
        ),
      ),
    );
  }

  void _openCalendar(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const CalendarBottomSheet(),
    );
  }
}
