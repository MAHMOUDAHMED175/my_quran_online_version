import 'package:my_quran/core/style/fonts/styles.dart';
import 'package:my_quran/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class OnboardingThreeScreen extends StatelessWidget {
  const OnboardingThreeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xffF6D365), Color(0xffB06A2E)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            textAlign: TextAlign.center,
            AppLocalizations.of(context)!.daily_worship_companion,
            style: TextStyles.black30w700(context),
          ),
          const SizedBox(height: 12),
          Text(
            "${AppLocalizations.of(context)!.prayer_features}\n${AppLocalizations.of(context)!.adhkar_and_hijri}\n${AppLocalizations.of(context)!.share_verses}\n",
            textAlign: TextAlign.center,
            style: TextStyles.black18w300(context),
          ),
          const SizedBox(height: 30),

          /// Icons
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Icon(Icons.mosque, size: 30.spMax),
              Icon(Icons.explore, size: 30.spMax),
              Icon(Icons.share, size: 30.spMax),
            ],
          ),
        ],
      ),
    );
  }
}
