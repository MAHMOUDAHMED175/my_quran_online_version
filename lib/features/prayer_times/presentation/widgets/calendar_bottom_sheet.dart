import 'package:my_quran/core/style/colors/colors_manager.dart';
import 'package:my_quran/core/style/fonts/styles.dart';
import 'package:my_quran/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hijri/hijri_calendar.dart';
import 'package:intl/intl.dart';

class CalendarBottomSheet extends StatefulWidget {
  const CalendarBottomSheet({super.key});

  @override
  State<CalendarBottomSheet> createState() => _CalendarBottomSheetState();
}

class _CalendarBottomSheetState extends State<CalendarBottomSheet> {
  bool isHijri = true;
  int selectedYear = HijriCalendar.now().hYear;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * .75,
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28.r)),
      ),
      child: Column(
        children: [
          _buildToggle(),
          SizedBox(height: 12.h),
          _buildYearSelector(),
          SizedBox(height: 16.h),
          Expanded(child: _buildCalendar()),
          _buildClose(),
        ],
      ),
    );
  }

  Widget _buildToggle() {
    return Container(
      decoration: BoxDecoration(
        color: ColorsManger.mainColor.withOpacity(.1),
        borderRadius: BorderRadius.circular(30.r),
      ),
      child: Row(
        children: [
          _toggleItem(
            AppLocalizations.of(context)!.hijri_calendar,
            isHijri,
            () {
              setState(() {
                isHijri = true;
                selectedYear = HijriCalendar.now().hYear;
              });
            },
          ),
          _toggleItem(
            AppLocalizations.of(context)!.gregorian_calendar,
            !isHijri,
            () {
              setState(() {
                isHijri = false;
                selectedYear = DateTime.now().year;
              });
            },
          ),
        ],
      ),
    );
  }

  Widget _toggleItem(String title, bool active, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 10.h),
          decoration: BoxDecoration(
            color: active ? ColorsManger.mainColor : Colors.transparent,
            borderRadius: BorderRadius.circular(30.r),
          ),
          child: Center(
            child: Text(
              title,
              style: TextStyles.white16w300(context).copyWith(
                color: active ? Colors.white : ColorsManger.mainColor,
                fontFamily: 'Cairo',
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildYearSelector() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          isHijri
              ? AppLocalizations.of(context)!.hijri_calendar_summary(selectedYear.toString())
              : AppLocalizations.of(context)!.gregorian_calendar_summary(selectedYear.toString()),
          style: TextStyles.black16w700(context),
        ),
        DropdownButton<int>(
          value: selectedYear,
          menuMaxHeight: 300.h,
          underline: const SizedBox(),
          icon: Icon(Icons.keyboard_arrow_down, color: ColorsManger.mainColor),
          items: List.generate(
            101, // 50 before + 1 current + 50 after
            (i) {
              final currentRefYear = isHijri
                  ? HijriCalendar.now().hYear
                  : DateTime.now().year;
              final year = currentRefYear - 50 + i;
              return DropdownMenuItem(
                value: year,
                child: Text('$year', style: TextStyles.black14w500(context)),
              );
            },
          ),
          onChanged: (v) => setState(() => selectedYear = v!),
        ),
      ],
    );
  }

  Widget _buildCalendar() {
    // Finalize variables for calendar generation

    final List<String> hijriMonths = [
      AppLocalizations.of(context)!.hijri_month_1,
      AppLocalizations.of(context)!.hijri_month_2,
      AppLocalizations.of(context)!.hijri_month_3,
      AppLocalizations.of(context)!.hijri_month_4,
      AppLocalizations.of(context)!.hijri_month_5,
      AppLocalizations.of(context)!.hijri_month_6,
      AppLocalizations.of(context)!.hijri_month_7,
      AppLocalizations.of(context)!.hijri_month_8,
      AppLocalizations.of(context)!.hijri_month_9,
      AppLocalizations.of(context)!.hijri_month_10,
      AppLocalizations.of(context)!.hijri_month_11,
      AppLocalizations.of(context)!.hijri_month_12,
    ];
    final List<String> weekDays = [
      AppLocalizations.of(context)!.saturday_short,
      AppLocalizations.of(context)!.sunday_short,
      AppLocalizations.of(context)!.monday_short,
      AppLocalizations.of(context)!.tuesday_short,
      AppLocalizations.of(context)!.wednesday_short,
      AppLocalizations.of(context)!.thursday_short,
      AppLocalizations.of(context)!.friday_short,
    ];

    int daysInMonth(int monthIndex) {
      if (isHijri) {
        return HijriCalendar().getDaysInMonth(selectedYear, monthIndex + 1);
      }

      return DateTime(selectedYear, monthIndex + 2, 0).day;
    }

    int getStartWeekDay(int monthIndex) {
      if (isHijri) {
        HijriCalendar h = HijriCalendar();
        h.hYear = selectedYear;
        h.hMonth = monthIndex + 1;
        h.hDay = 1;
        // timestamp matches a gregorian date, use it to find weekday
        // Note: hijriToGregorian returns DateTime
        DateTime dt = h.hijriToGregorian(h.hYear, h.hMonth, h.hDay);
        // DateTime 1 = Mon ... 6 = Sat, 7 = Sun
        // Map to 0 = Sat, 1 = Sun ... 6 = Fri
        return (dt.weekday + 1) % 7;
      } else {
        DateTime dt = DateTime(selectedYear, monthIndex + 1, 1);
        return (dt.weekday + 1) % 7;
      }
    }

    final months = isHijri
        ? hijriMonths
        : List.generate(
            12,
            (i) => DateFormat.MMMM(Localizations.localeOf(context).languageCode).format(DateTime(selectedYear, i + 1)),
          );

    return GridView.builder(
      itemCount: 12,
      padding: EdgeInsets.only(bottom: 20.h),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: MediaQuery.sizeOf(context).width > 800 ? 3 : 2,
        childAspectRatio: MediaQuery.sizeOf(context).height > 800 ? 0.6 : 0.55,
        crossAxisSpacing: 10.w,
        mainAxisSpacing: 10.h,
      ),
      itemBuilder: (_, index) {
        final daysCount = daysInMonth(index);
        final startOffset = getStartWeekDay(index);

        return Container(
          padding: EdgeInsets.all(8.w),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: ColorsManger.grey.withOpacity(.3)),
          ),
          child: Column(
            children: [
              Text(months[index], style: TextStyles.black14w500(context)),
              SizedBox(height: 6.h),

              // Weekday Headers
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: weekDays
                    .map(
                      (day) => Expanded(
                        child: Center(
                          child: Text(
                            day,
                            style: TextStyles.grey12w400(
                              context,
                            ).copyWith(fontSize: 10.sp),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                    )
                    .toList(),
              ),
              SizedBox(height: 4.h),

              // Days Grid
              Expanded(
                child: GridView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 7,
                    childAspectRatio: 1, // square cells
                  ),
                  itemCount: startOffset + daysCount,
                  itemBuilder: (context, gridIndex) {
                    if (gridIndex < startOffset) {
                      return const SizedBox();
                    }

                    final dayNum = gridIndex - startOffset + 1;
                    bool isToday = false;

                    if (isHijri) {
                      final hNow = HijriCalendar.now();
                      isToday =
                          selectedYear == hNow.hYear &&
                          index == (hNow.hMonth - 1) &&
                          dayNum == hNow.hDay;
                    } else {
                      final dNow = DateTime.now();
                      isToday =
                          selectedYear == dNow.year &&
                          index == (dNow.month - 1) &&
                          dayNum == dNow.day;
                    }

                    return Center(
                      child: Container(
                        width: 24.w,
                        height: 24.w,
                        decoration: BoxDecoration(
                          color: isToday
                              ? ColorsManger.mainColor
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(5.r),
                        ),
                        child: Center(
                          child: Text(
                            '$dayNum',
                            style: TextStyles.black12w500(context).copyWith(
                              color: isToday ? Colors.white : Colors.black,
                              fontSize: 10.sp,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildClose() {
    return Padding(
      padding: EdgeInsets.only(top: 12.h),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: ColorsManger.mainColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20.r),
            ),
          ),
          onPressed: () => Navigator.pop(context),
          child: Text(AppLocalizations.of(context)!.close, style: TextStyles.white16w300(context)),
        ),
      ),
    );
  }
}
