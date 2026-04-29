import 'package:my_quran/core/style/colors/colors_manager.dart';
import 'package:my_quran/core/style/fonts/styles.dart';
import 'package:my_quran/l10n/app_localizations.dart';
import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: ColorsManger.whiteGreen,
      appBar: AppBar(
        title: Text(
          l10n.privacy_policy,
          style: TextStyles.white20w700(context),
        ),
        centerTitle: true,
        backgroundColor: ColorsManger.mainColor,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: FadeInUp(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24.w),
          child: Container(
            padding: EdgeInsets.all(20.w),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15.r),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Text(
                    l10n.privacy_policy_title,
                    style: TextStyles.black20w700(
                      context,
                    ).copyWith(color: ColorsManger.mainColor),
                    textAlign: TextAlign.center,
                  ),
                ),
                SizedBox(height: 24.h),
                _buildSection(
                  context,
                  title: l10n.privacy_intro_title,
                  content: l10n.privacy_intro_content,
                ),
                _buildSection(
                  context,
                  title: l10n.privacy_location_title,
                  content: l10n.privacy_location_content,
                ),
                _buildSection(
                  context,
                  title: l10n.privacy_storage_title,
                  content: l10n.privacy_storage_content,
                ),
                _buildSection(
                  context,
                  title: l10n.privacy_internet_title,
                  content: l10n.privacy_internet_content,
                ),
                _buildSection(
                  context,
                  title: l10n.privacy_security_title,
                  content: l10n.privacy_security_content,
                ),
                _buildSection(
                  context,
                  title: l10n.privacy_changes_title,
                  content: l10n.privacy_changes_content,
                ),
                _buildSection(
                  context,
                  title: l10n.privacy_contact_title,
                  content: l10n.privacy_contact_content,
                ),
                SizedBox(height: 20.h),
                Center(
                  child: Text(
                    l10n.privacy_last_updated,
                    style: TextStyles.grey12w400(context),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSection(
    BuildContext context, {
    required String title,
    required String content,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: 24.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.shield_rounded,
                color: ColorsManger.mainColor,
                size: 20.sp,
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: Text(title, style: TextStyles.black16w700(context)),
              ),
            ],
          ),
          SizedBox(height: 8.h),
          Text(
            content,
            style: TextStyles.grey14w400(context).copyWith(height: 1.6),
          ),
        ],
      ),
    );
  }
}
