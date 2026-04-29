import 'package:my_quran/core/style/colors/colors_manager.dart';
import 'package:my_quran/core/style/fonts/styles.dart';
import 'package:my_quran/l10n/app_localizations.dart';
import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppInfoScreen extends StatelessWidget {
  const AppInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: ColorsManger.whiteGreen,
      appBar: AppBar(
        title: Text(
          l10n.app_info,
          style: TextStyles.white20w700(context),
        ),
        centerTitle: true,
        backgroundColor: ColorsManger.mainColor,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: FadeInDown(
              child: Padding(
                padding: EdgeInsets.all(24.w),
                child: Column(
                  children: [
                    Container(
                      padding: EdgeInsets.all(16.w),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: ColorsManger.mainColor.withValues(alpha: 0.2),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Image.asset(
                        'assets/images/app_logo.png',
                        width: 80.w,
                        height: 80.w,
                        errorBuilder: (context, error, stackTrace) => Icon(
                          Icons.mosque,
                          size: 80.w,
                          color: ColorsManger.mainColor,
                        ),
                      ),
                    ),
                    SizedBox(height: 16.h),
                    Text(
                      l10n.app_name_full,
                      style: TextStyles.black24w700(context).copyWith(
                        color: ColorsManger.mainColor,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      l10n.app_subtitle,
                      style: TextStyles.grey14w400(context),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                _buildFeatureTitle(context, l10n.app_features_title),
                _buildFeatureItem(
                  context,
                  icon: Icons.menu_book_rounded,
                  title: l10n.feature_quran_title,
                  description: l10n.feature_quran_desc,
                ),
                _buildFeatureItem(
                  context,
                  icon: Icons.mosque_rounded,
                  title: l10n.feature_prayer_title,
                  description: l10n.feature_prayer_desc,
                ),
                _buildFeatureItem(
                  context,
                  icon: Icons.nightlight_round,
                  title: l10n.feature_azkar_title,
                  description: l10n.feature_azkar_desc,
                ),
                _buildFeatureItem(
                  context,
                  icon: Icons.menu_book_outlined,
                  title: l10n.feature_hadiths_title,
                  description: l10n.feature_hadiths_desc,
                ),
                _buildFeatureItem(
                  context,
                  icon: Icons.explore_rounded,
                  title: l10n.feature_qibla_title,
                  description: l10n.feature_qibla_desc,
                ),
                _buildFeatureItem(
                  context,
                  icon: Icons.video_library_rounded,
                  title: l10n.feature_videos_title,
                  description: l10n.feature_videos_desc,
                ),
                _buildFeatureItem(
                  context,
                  icon: Icons.radio_rounded,
                  title: l10n.feature_radio_title,
                  description: l10n.feature_radio_desc,
                ),
                _buildFeatureItem(
                  context,
                  icon: Icons.library_books_rounded,
                  title: l10n.feature_library_title,
                  description: l10n.feature_library_desc,
                ),
                SizedBox(height: 40.h),
                Center(
                  child: Text(
                    l10n.app_version,
                    style: TextStyles.grey12w400(context),
                  ),
                ),
                SizedBox(height: 40.h),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureTitle(BuildContext context, String title) {
    return Padding(
      padding: EdgeInsets.only(bottom: 16.h, right: 8.w, left: 8.w),
      child: Text(
        title,
        style: TextStyles.black16w700(context),
      ),
    );
  }

  Widget _buildFeatureItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String description,
  }) {
    return FadeInUp(
      child: Container(
        margin: EdgeInsets.only(bottom: 12.h),
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.03),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.all(10.w),
              decoration: BoxDecoration(
                color: ColorsManger.mainColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Icon(icon, color: ColorsManger.mainColor, size: 24.sp),
            ),
            SizedBox(width: 16.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: TextStyles.black14w500(context).copyWith(fontWeight: FontWeight.w700)),
                  SizedBox(height: 6.h),
                  Text(
                    description,
                    style: TextStyles.grey12w400(context).copyWith(height: 1.5),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
