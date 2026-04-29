import 'package:my_quran/core/common/screen/under_build_screen.dart';
import 'package:my_quran/core/routes/base_routes.dart';
import 'package:my_quran/features/articles/presentation/view/articles_screen.dart';
import 'package:my_quran/features/azkar/presentation/view/azkar_details_screen.dart';
import 'package:my_quran/features/azkar/presentation/view/azkar_screen.dart';
import 'package:my_quran/features/books/presentation/view/widgets/book_widget.dart';
import 'package:my_quran/features/hadith_book/presentation/view/screen/books_hadiths_screen.dart';
import 'package:my_quran/features/khotab/presentation/view/widgets/khotab_widget.dart';
import 'package:my_quran/features/prayer_times/presentation/view/asma_allah_screen.dart';
import 'package:my_quran/features/qibla/presentation/view/qibla_screen.dart';
import 'package:my_quran/features/media_content/presentation/view/media_content_screen.dart';
import 'package:my_quran/features/onboarding_screen/on_boarding_screens/onboarding_main.dart';
import 'package:my_quran/features/onboarding_screen/on_boarding_screens/onboarding_one.dart';
import 'package:my_quran/features/onboarding_screen/on_boarding_screens/onboarding_three%20.dart';
import 'package:my_quran/features/onboarding_screen/on_boarding_screens/onboarding_two.dart';
import 'package:my_quran/features/onboarding_screen/splash_screen.dart';
import 'package:my_quran/features/home/presentation/view/home_screen.dart';
import 'package:my_quran/features/prayer_times/presentation/view/prayer_times_screen.dart';
import 'package:my_quran/features/quran/presentation/view/quran_main_screen.dart';
import 'package:my_quran/features/search/presentation/view/search_screen.dart';
import 'package:my_quran/features/settings/presentation/view/settings_screen.dart';
import 'package:my_quran/features/radio/presentation/view/radio_screen.dart';
import 'package:my_quran/features/settings/presentation/view/feedback_screen.dart';
import 'package:my_quran/features/surah_details/presentation/view/surah_details_screen.dart';
import 'package:my_quran/features/settings/presentation/view/tajweed_rules_screen.dart';
import 'package:my_quran/features/settings/presentation/view/app_info_screen.dart';
import 'package:my_quran/features/settings/presentation/view/privacy_policy_screen.dart';
import 'package:flutter/material.dart';

class AppRoutes {
  static const String splashScreen = 'splashScreen';
  static const String onboardingMain = 'onboarding_main';
  static const String onboardingOne = 'onboarding_one';
  static const String onboardingTwo = 'onboarding_two';
  static const String onboardingThree = 'onboarding_three';
  static const String locationSalahTimes = 'location_salah_times';
  static const String azkarScreen = 'azkar_screen';
  static const String azkarDetailsScreen = 'azkar_details_screen';
  static const String qiblaScreen = 'qibla_screen';
  static const String mediaContentScreen = 'media_content_screen';
  static const String homeScreen = 'home_screen';
  static const String prayerTimesScreen = 'prayer_times_screen';
  static const String quranMainScreen = 'quran_main_screen';
  static const String searchScreen = 'search_screen';
  static const String settingsScreen = 'settings_screen';
  static const String surahDetailsScreen = 'surah_details_screen';
  static const String surahListScreen = 'surah_list_screen';
  static const String asmaAllahScreen = 'asma_allah_screen';
  static const String booksHadithsScreen = 'books_hadiths_screen';
  static const String booksScreen = 'books_screen';
  static const String khotabScreen = 'khotab_screen';
  static const String radioScreen = 'radio_screen';
  static const String feedbackScreen = 'feedback_screen';
  static const String articlesScreen = 'articles_screen';
  static const String tajweedRulesScreen = 'tajweed_rules_screen';
  static const String appInfoScreen = 'app_info_screen';
  static const String privacyPolicyScreen = 'privacy_policy_screen';

  static Route<void> onGenerateRoute(RouteSettings settings) {
    // final args = settings.arguments;
    switch (settings.name) {
      case splashScreen:
        return BaseRoute(page: const SplashScreen());
      case onboardingMain:
        return BaseRoute(page: const OnBoardingScreen());
      case onboardingOne:
        return BaseRoute(page: const OnboardingOneScreen());
      case onboardingTwo:
        return BaseRoute(page: const OnboardingTwoScreen());
      case onboardingThree:
        return BaseRoute(page: const OnboardingThreeScreen());

      case azkarScreen:
        return BaseRoute(page: const AzkarScreen());
      case azkarDetailsScreen:
        final args = settings.arguments as Map<String, dynamic>;
        return BaseRoute(
          page: AzkarDetailsScreen(
            category: args['category'],
            azkarList: args['azkarList'],
            color: args['color'],
          ),
        );
      case qiblaScreen:
        return BaseRoute(page: const QiblaScreen());
      case mediaContentScreen:
        return BaseRoute(page: const MediaContentScreen());
      case homeScreen:
        return BaseRoute(page: const HomeScreen());
      case quranMainScreen:
        return BaseRoute(page: const QuranMainScreen());
      case prayerTimesScreen:
        return BaseRoute(page: const PrayerTimesScreen());
      case searchScreen:
        return BaseRoute(page: const SearchScreen());
      case settingsScreen:
        return BaseRoute(page: const SettingsScreen());
      case surahDetailsScreen:
        final args = settings.arguments as Map<String, dynamic>;
        return BaseRoute(
          page: SurahDetailsScreen(
            surah: args['surah'],
            initialAyahIndex: args['initialAyahIndex'],
          ),
        );
      case asmaAllahScreen:
        return BaseRoute(page: const AsmaAllahScreen());
      case booksHadithsScreen:
        return BaseRoute(page: const BooksHadithsScreen());
      case booksScreen:
        return BaseRoute(page: const BookWidget());
      case khotabScreen:
        return BaseRoute(page: const KhotabWidget());
      case radioScreen:
        return BaseRoute(page: const RadioScreen());
      case feedbackScreen:
        return BaseRoute(page: const FeedbackScreen());
      case articlesScreen:
        return BaseRoute(page: const ArticlesScreen());
      case tajweedRulesScreen:
        return BaseRoute(page: const TajweedRulesScreen());
      case appInfoScreen:
        return BaseRoute(page: const AppInfoScreen());
      case privacyPolicyScreen:
        return BaseRoute(page: const PrivacyPolicyScreen());

      default:
        return BaseRoute(page: const PageUnderBuildScreen());
    }
  }
}
