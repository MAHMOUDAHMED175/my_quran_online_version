import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_quran/l10n/app_localizations.dart';
import 'package:my_quran/core/style/colors/colors_manager.dart';
import 'package:my_quran/core/style/fonts/styles.dart';
import '../../domain/entities/search_quran_entity.dart';

class SearchAyahWidget extends StatelessWidget {
  final SearchAyahEntity ayah;
  final VoidCallback onTap;

  const SearchAyahWidget({super.key, required this.ayah, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(15.r),
      child: Container(
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15.r),
          boxShadow: [
            BoxShadow(
              color: ColorsManger.shadowColor,
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
          border: Border.all(
            color: ColorsManger.mainColor.withOpacity(0.1),
            width: 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 10.w,
                    vertical: 4.h,
                  ),
                  decoration: BoxDecoration(
                    color: ColorsManger.mainColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Text(
                    '${ayah.surahName} : ${ayah.ayahNumber}',
                    style: TextStyles.black12w500(context).copyWith(
                      color: ColorsManger.mainColor,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Cairo',
                    ),
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 16.sp,
                  color: ColorsManger.mainColor,
                ),
              ],
            ),
            SizedBox(height: 12.h),
            Text(
              '﴿${ayah.ayahText}﴾',
              textAlign: TextAlign.right,
              textDirection: TextDirection.rtl,
              style: TextStyles.black18w700(
                context,
              ).copyWith(fontFamily: 'Amiri', height: 1.6, fontSize: 20.sp),
            ),
            SizedBox(height: 12.h),
            Divider(color: ColorsManger.mainColor.withOpacity(0.1)),
            SizedBox(height: 8.h),
            Text(
              AppLocalizations.of(context)!.tafsir_label,
              textAlign: TextAlign.right,
              textDirection: TextDirection.rtl,
              style: TextStyles.black14w500(context).copyWith(
                color: ColorsManger.mainColor,
                fontWeight: FontWeight.bold,
                fontFamily: 'Cairo',
              ),
            ),
            SizedBox(height: 4.h),
            Text(
              ayah.tafsirText,
              textAlign: TextAlign.right,
              textDirection: TextDirection.rtl,
              style: TextStyles.black14w400(context).copyWith(
                fontFamily: 'Amiri',
                height: 1.5,
                color: ColorsManger.textColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
