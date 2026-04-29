import 'dart:async';

import 'package:my_quran/core/extensions/context_extension.dart';
import 'package:my_quran/core/routes/app_routes.dart';
import 'package:my_quran/core/services/shared_pref/pref_keys.dart';
import 'package:my_quran/core/services/shared_pref/shared_pref.dart';
import 'package:my_quran/l10n/app_localizations.dart';
import 'package:my_quran/core/style/colors/colors_manager.dart';
import 'package:my_quran/core/style/fonts/styles.dart';
import 'package:my_quran/core/style/images/app_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

/*

flutter:
  assets:
    - assets/images/quran_icon.png
    - assets/images/mosque_bg.png
*/
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  @override
  void initState() {
    super.initState();
    SharedPref().setBoolean(PrefKeys.language, true);

    Timer(const Duration(seconds: 1), () {
      context.pushReplacementNamed(
        SharedPref().getBoolean("onBoarding") != null
            ? AppRoutes.homeScreen
            : AppRoutes.onboardingMain,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xff0F3D2E), Color(0xffC9A24D)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            /// Mosque Background
            Opacity(
              opacity: 0.15,
              child: Image.asset(
                AppImages.backgroundMosqueSplashScreen,
                width: double.infinity,

                fit: BoxFit.contain,
              ),
            ),

            /// Icon Animation
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.amber.shade400, width: 3),
                    boxShadow: [
                      BoxShadow(
                        color: ColorsManger.borderColor,
                        blurRadius: 20.sp,
                      ),
                    ],
                  ),
                  child: SvgPicture.asset(
                    'assets/svg/icon_app.svg',
                    height: 80.sp,
                    width: 80.sp,
                    fit: BoxFit.contain,
                  ),

                  //   Icon(
                  //     Icons.,
                  //     size: 80.sp,
                  //     color: Colors.amber.shade400,
                  //   ),
                  // ),
                ),

                SizedBox(height: 60.h),

                /// App Name
                Text(AppLocalizations.of(context)!.app_name_splash, style: TextStyles.black30w700(context)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
