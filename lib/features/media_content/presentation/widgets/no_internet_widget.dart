import 'package:my_quran/core/style/colors/colors_manager.dart';
import 'package:my_quran/core/style/fonts/styles.dart';
import 'package:my_quran/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:animate_do/animate_do.dart';

class NoInternetWidget extends StatelessWidget {
  final VoidCallback onRetry;

  const NoInternetWidget({super.key, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(20.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FadeInDown(
              child: Icon(
                Icons.wifi_off_rounded,
                size: 100.sp,
                color: ColorsManger.mainColor.withValues(alpha: 0.5),
              ),
            ),
            SizedBox(height: 20.h),
            FadeInLeft(
              child: Text(
                AppLocalizations.of(context)!.no_internet_connection,
                style: TextStyles.black20w700(context),
              ),
            ),
            SizedBox(height: 10.h),
            FadeInRight(
              child: Text(
                AppLocalizations.of(context)!.please_check_network,
                textAlign: TextAlign.center,
                style: TextStyles.grey16w400(context),
              ),
            ),
            SizedBox(height: 30.h),
            FadeInUp(
              child: ElevatedButton(
                onPressed: onRetry,
                style: ElevatedButton.styleFrom(
                  backgroundColor: ColorsManger.mainColor,
                  padding: EdgeInsets.symmetric(
                    horizontal: 40.w,
                    vertical: 12.h,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30.r),
                  ),
                ),
                child: Text(
                  AppLocalizations.of(context)!.retry,
                  style: TextStyles.white16w700(context),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
