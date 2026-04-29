import 'package:my_quran/core/style/fonts/styles.dart';
import 'package:my_quran/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class OnboardingTwoScreen extends StatelessWidget {
  const OnboardingTwoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color.fromARGB(255, 28, 99, 131),
            Color.fromARGB(255, 3, 38, 50),
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            textAlign: TextAlign.center,
            AppLocalizations.of(context)!.search_and_understand,
            style: TextStyles.white30w700(context),
          ),
          const SizedBox(height: 12),
          Text(
            "${AppLocalizations.of(context)!.search_by_surah_or_verse}\n${AppLocalizations.of(context)!.tafsir_ar_en}\n${AppLocalizations.of(context)!.audio_with_notifications}",
            textAlign: TextAlign.center,
            style: TextStyles.white16w300(context),
          ),
          const SizedBox(height: 20),

          /// Search Bar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30),
            ),
            child: TextField(
              readOnly: true,

              decoration: InputDecoration(
                icon: Icon(Icons.search),
                hintText: AppLocalizations.of(
                  context,
                )!.search_by_surah_or_verse,
                hintStyle: TextStyles.black16w300(context),
                border: InputBorder.none,
              ),
            ),
          ),

          const SizedBox(height: 20),

          /// Verse Card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                Text(
                  "﴾   ${AppLocalizations.of(context)!.increase_me_knowledge} ﴿",
                  textAlign: TextAlign.center,
                  style: TextStyles.black24w700(context),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: const [Icon(Icons.headphones)],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
