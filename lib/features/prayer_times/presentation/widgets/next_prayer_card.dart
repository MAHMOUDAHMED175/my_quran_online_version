import 'dart:async';
import 'package:my_quran/core/style/colors/colors_manager.dart';
import 'package:my_quran/core/style/fonts/styles.dart';
import 'package:my_quran/features/prayer_times/domain/entities/prayer_times_entity.dart';
import 'package:my_quran/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NextPrayerCard extends StatefulWidget {
  final PrayerResponseEntity prayerData;
  const NextPrayerCard({super.key, required this.prayerData});

  @override
  State<NextPrayerCard> createState() => _NextPrayerCardState();
}

class _NextPrayerCardState extends State<NextPrayerCard> {
  Timer? _timer;
  String _remainingTime = '';
  String _nextPrayerName = '';

  @override
  void initState() {
    super.initState();
    // wait until after first build so that context-based lookups (localizations)
    // are safe; avoids the assertion about dependOnInheritedWidgetOfExactType
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _startTimer();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startTimer() {
    // first calculation is safe since this method is called after build
    _calculateNextPrayer();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      _calculateNextPrayer();
    });
  }

  void _calculateNextPrayer() {
    final timings = widget.prayerData.data.timings;
    final now = DateTime.now();

    // Helper to parse time string (HH:mm) to DateTime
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

    Map<String, dynamic>? next;
    for (var prayer in prayers) {
      if ((prayer['time'] as DateTime).isAfter(now)) {
        next = prayer;
        break;
      }
    }

    if (next == null) {
      // Next is Fajr tomorrow
      final tomorrow = now.add(const Duration(days: 1));
      final fajrParts = timings.fajr.split(':');
      final nextFajr = DateTime(
        tomorrow.year,
        tomorrow.month,
        tomorrow.day,
        int.parse(fajrParts[0]),
        int.parse(fajrParts[1]),
      );
      next = {'name': 'Fajr', 'time': nextFajr};
    }

    final diff = (next['time'] as DateTime).difference(now);
    final hours = diff.inHours.toString().padLeft(2, '0');
    final minutes = (diff.inMinutes % 60).toString().padLeft(2, '0');
    final seconds = (diff.inSeconds % 60).toString().padLeft(2, '0');

    String _getLocalizedPrayerName(String name, BuildContext context) {
      final l10n = AppLocalizations.of(context)!;
      switch (name) {
        case 'Fajr':
          return l10n.fajr;
        case 'Dhuhr':
          return l10n.dhuhr;
        case 'Asr':
          return l10n.asr;
        case 'Maghrib':
          return l10n.maghrib;
        case 'Isha':
          return l10n.isha;
        default:
          return name;
      }
    }

    if (mounted) {
      setState(() {
        _nextPrayerName = _getLocalizedPrayerName(next!['name'], context);
        _remainingTime = '$hours:$minutes:$seconds';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        color: ColorsManger.mainColor,
        borderRadius: BorderRadius.circular(25.r),
        boxShadow: [
          BoxShadow(
            color: ColorsManger.mainColor.withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            AppLocalizations.of(context)!.next_prayer,
            style: TextStyles.white16w300(context),
          ),
          SizedBox(height: 8.h),
          Text(_nextPrayerName, style: TextStyles.white30w700(context)),
          SizedBox(height: 12.h),
          Text(
            '${AppLocalizations.of(context)!.remaining}: $_remainingTime',
            style: TextStyles.white20w700(context),
          ),
        ],
      ),
    );
  }
}
