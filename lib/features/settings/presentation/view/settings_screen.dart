import 'package:my_quran/core/app/app_cubit/cubit/app_cubit_cubit.dart';
import 'package:my_quran/core/routes/app_routes.dart';
import 'package:my_quran/core/style/colors/colors_manager.dart';
import 'package:my_quran/core/style/fonts/styles.dart';
import 'package:my_quran/features/settings/presentation/widgets/settings_section_header.dart';
import 'package:my_quran/features/settings/presentation/widgets/settings_tile.dart';
import 'package:my_quran/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:in_app_review/in_app_review.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _isDarkMode = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManger.whiteGreen,
      appBar: AppBar(
        backgroundColor: ColorsManger.mainColor,
        title: Text(
          AppLocalizations.of(context)!.settings,
          style: TextStyles.white20w700(context),
        ),
        centerTitle: true,
      ),
      body: ListView(
        padding: EdgeInsets.all(20.w),
        children: [
          SettingsSectionHeader(
            title: AppLocalizations.of(context)!.general_appearance,
          ),

          BlocBuilder<AppCubit, AppCubitState>(
            builder: (context, state) {
              return SettingsTile(
                title: AppLocalizations.of(context)!.language_title,
                trailing: Text(
                  context.read<AppCubit>().currentLangCode == 'ar'
                      ? AppLocalizations.of(context)!.arabic
                      : AppLocalizations.of(context)!.english,
                  style: TextStyles.grey14w400(context),
                ),
                onTap: () {
                  if (context.read<AppCubit>().currentLangCode == 'en') {
                    context.read<AppCubit>().toArabic();
                  } else {
                    context.read<AppCubit>().toEnglish();
                  }
                },
              );
            },
          ),

          SizedBox(height: 25.h),
          SettingsSectionHeader(
            title: AppLocalizations.of(context)!.reading_settings,
          ),
          BlocBuilder<AppCubit, AppCubitState>(
            builder: (context, state) {
              return SettingsTile(
                title: AppLocalizations.of(context)!.font_type,
                trailing: Text(
                  context.read<AppCubit>().currentFontFamily,
                  style: TextStyles.grey14w400(context),
                ),
                onTap: _showFontSelectionDialog,
              );
            },
          ),
          SizedBox(height: 25.h),
          SettingsSectionHeader(title: AppLocalizations.of(context)!.about_app),
          SettingsTile(
            title: AppLocalizations.of(context)!.tajweed_guide,
            onTap: () {
              Navigator.pushNamed(context, AppRoutes.tajweedRulesScreen);
            },
          ),
          SettingsTile(
            title: AppLocalizations.of(context)!.app_info,
            onTap: () {
              Navigator.pushNamed(context, AppRoutes.appInfoScreen);
            },
          ),
          SettingsTile(
            title: AppLocalizations.of(context)!.privacy_policy,
            onTap: () {
              Navigator.pushNamed(context, AppRoutes.privacyPolicyScreen);
            },
          ),
          SettingsTile(
            title: AppLocalizations.of(context)!.feedback_title,
            onTap: () {
              Navigator.pushNamed(context, AppRoutes.feedbackScreen);
            },
          ),
          SettingsTile(
            title: AppLocalizations.of(context)!.rate_app,
            onTap: () async {
              final inAppReview = InAppReview.instance;
              try {
                if (await inAppReview.isAvailable()) {
                  await inAppReview.requestReview();
                } else {
                  // Fallback to open the store listing directly if in-app review is not available
                  await inAppReview.openStoreListing(appStoreId: 'com.myqurany.app');
                }
              } catch (e) {
                // If anything fails, try to open the store listing directly as a last resort
                await inAppReview.openStoreListing(appStoreId: 'com.myqurany.app');
              }
            },
          ),
        ],
      ),
    );
  }

  void _showFontSelectionDialog() {
    final cubit = context.read<AppCubit>();
    final isArabic = cubit.currentLangCode == 'ar';
    final fonts = isArabic
        ? ['Cairo', 'Amiri', 'Tajawal']
        : ['Montserrat', 'Roboto', 'Open Sans'];

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(
            AppLocalizations.of(context)!.font_type,
            style: TextStyles.black16w700(context),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: fonts.map((font) {
              return ListTile(
                title: Text(font, style: TextStyle(fontFamily: font)),
                trailing: cubit.currentFontFamily == font
                    ? Icon(Icons.check, color: ColorsManger.mainColor)
                    : null,
                onTap: () {
                  cubit.changeFont(font);
                  Navigator.pop(context);
                },
              );
            }).toList(),
          ),
        );
      },
    );
  }
}
