import 'package:my_quran/core/extensions/context_extension.dart';
import 'package:my_quran/core/routes/app_routes.dart';
import 'package:my_quran/core/services/shared_pref/shared_pref.dart';
import 'package:my_quran/features/onboarding_screen/on_boarding_screens/onboarding_one.dart';
import 'package:my_quran/features/onboarding_screen/on_boarding_screens/onboarding_three%20.dart';
import 'package:my_quran/features/onboarding_screen/on_boarding_screens/onboarding_two.dart';
import 'package:my_quran/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  final PageController _controller = PageController();
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView(
            controller: _controller,
            onPageChanged: (index) {
              setState(() => currentIndex = index);
            },
            children: [
              OnboardingOneScreen(),
              OnboardingTwoScreen(),
              OnboardingThreeScreen(),
            ],
          ),

          /// Dots Indicator
          Positioned(
            bottom: 90,
            left: 0,
            right: 0,
            child: Center(
              child: SmoothPageIndicator(
                controller: _controller,
                count: 3,
                effect: WormEffect(
                  dotHeight: 10,
                  dotWidth: 10,
                  activeDotColor: Colors.white,
                  dotColor: Colors.white38,
                ),
              ),
            ),
          ),

          /// Next Button
          Positioned(
            bottom: 20,
            left: 24,
            right: 24,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green.shade700,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              onPressed: () {
                if (currentIndex < 2) {
                  _controller.nextPage(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  );
                } else {
                  SharedPref().setBoolean("onBoarding", true);

                  context.pushReplacementNamed(AppRoutes.homeScreen);
                }
              },
              child: Text(
                currentIndex == 2
                    ? AppLocalizations.of(context)!.start_now
                    : AppLocalizations.of(context)!.next,
                style: GoogleFonts.amiri(
                  fontSize: 20,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
