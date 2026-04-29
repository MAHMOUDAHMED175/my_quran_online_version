import 'package:my_quran/core/style/colors/colors_manager.dart';
import 'package:my_quran/core/style/fonts/styles.dart';
import 'package:my_quran/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

Widget buildLastReadCard(
  BuildContext context, {
  Map<String, dynamic>? bookmark,
  VoidCallback? onContinueReading,
}) {
  final hasBookmark = bookmark != null;
  final surahName = bookmark?['surahName'] ?? 'No Bookmark';
  final ayahNumber = bookmark?['ayahNumber'] ?? 0;

  return Container(
    width: double.infinity,
    padding: EdgeInsets.all(20.w),
    decoration: BoxDecoration(
      gradient: LinearGradient(
        colors: [
          ColorsManger.mainColor,
          hasBookmark ? const Color(0xff4A6FA5) : Colors.grey,
        ],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      borderRadius: BorderRadius.circular(25.r),
      boxShadow: [
        BoxShadow(
          color: ColorsManger.mainColor.withOpacity(0.3),
          blurRadius: 20,
          offset: const Offset(0, 10),
        ),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(Icons.bookmark_rounded, color: Colors.white, size: 20),
            SizedBox(width: 8.w),
            Text(
              AppLocalizations.of(context)!.last_read,
              style: TextStyles.white16w300(
                context,
              ).copyWith(fontWeight: FontWeight.bold),
            ),
          ],
        ),
        SizedBox(height: 20.h),
        Text(
          hasBookmark ? surahName : 'لم تشرع في القراءة بعد',
          style: TextStyles.white30w700(context),
        ),
        SizedBox(height: 4.h),
        if (hasBookmark)
          Text(
            'الآية رقم: $ayahNumber',
            style: TextStyles.white12w500(context),
          ),
        SizedBox(height: 12.h),
        if (hasBookmark)
          ElevatedButton(
            onPressed: onContinueReading,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: ColorsManger.mainColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10.r),
              ),
            ),
            child: Text(AppLocalizations.of(context)!.continue_reading),
          ),
      ],
    ),
  );
}
