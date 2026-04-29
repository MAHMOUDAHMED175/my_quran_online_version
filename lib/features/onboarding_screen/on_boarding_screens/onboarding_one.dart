import 'package:my_quran/core/app/app_cubit/cubit/app_cubit_cubit.dart';
import 'package:my_quran/core/services/shared_pref/pref_keys.dart';
import 'package:my_quran/core/services/shared_pref/shared_pref.dart';
import 'package:my_quran/core/style/colors/colors_manager.dart';
import 'package:my_quran/core/style/fonts/styles.dart';
import 'package:my_quran/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

class OnboardingOneScreen extends StatefulWidget {
  const OnboardingOneScreen({super.key});

  @override
  State<OnboardingOneScreen> createState() => _OnboardingOneScreenState();
}

class _OnboardingOneScreenState extends State<OnboardingOneScreen> {
  initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _showLanguageDialog();
    });
  }

  void _showLanguageDialog() {
    showDialog(
      context: context,
      barrierDismissible: false, // ممنوع يقفل بالضغط برّه
      builder: (context) {
        return WillPopScope(
          onWillPop: () async => false, // ممنوع زرار Back
          child: BlocBuilder<AppCubit, AppCubitState>(
            builder: (context, state) {
              return AlertDialog(
                shadowColor: ColorsManger.greenWhite,
                backgroundColor: const Color.fromARGB(255, 134, 179, 155),
                elevation: 8,
                title: Center(
                  child: Text(
                    AppLocalizations.of(context)!.choose_language,
                    style: TextStyles.black24w700(context),
                  ),
                ),

                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        context.read<AppCubit>().toEnglish().then((_) {
                          Navigator.of(context).pop(); // يقفل الديالوج
                        });
                      },
                      child: Text(
                        AppLocalizations.of(context)!.englishh,
                        style: TextStyles.black16w300(context),
                      ),
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: () async {
                        await context.read<AppCubit>().toArabic().then((_) {
                          Navigator.of(context).pop(); // يقفل الديالوج
                        });
                      },
                      child: Text(
                        AppLocalizations.of(context)!.arabicc,
                        style: TextStyles.black16w300(context),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }

  // Navigator.of(context).pop(); // يقفل الديالوج

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [ColorsManger.whiteGreen, ColorsManger.greenWhite],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            AppLocalizations.of(context)!.read_quran_your_way,
            textAlign: TextAlign.center,
            style: TextStyles.black24w700(context),
          ),
          const SizedBox(height: 12),
          Text(
            "${AppLocalizations.of(context)!.read_quran_your_way}\n${AppLocalizations.of(context)!.last_reading_saved}\n${AppLocalizations.of(context)!.font_and_tajweed_control}\n${AppLocalizations.of(context)!.view_modes}",
            textAlign: TextAlign.center,
            style: TextStyles.black16w300(context),
          ),
          const SizedBox(height: 30),

          /// Quran Image
          SvgPicture.asset(
            'assets/svg/icon_app.svg',
            height: 100.sp,
            width: 100.sp,
            fit: BoxFit.contain,
          ),

          const SizedBox(height: 20),

          /// Fake Slider
          Slider(
            value: 0.6,
            onChanged: (_) {},
            activeColor: ColorsManger.green,
            inactiveColor: ColorsManger.whiteGreen.withOpacity(0.4),
          ),
        ],
      ),
    );
  }
}
