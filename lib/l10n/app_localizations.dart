import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @about_app.
  ///
  /// In en, this message translates to:
  /// **'about app'**
  String get about_app;

  /// No description provided for @about_description.
  ///
  /// In en, this message translates to:
  /// **'My Quran is your comprehensive companion for reading and understanding the Holy Quran, with Tajweed rules, prayer times, and Islamic content.'**
  String get about_description;

  /// No description provided for @about_title.
  ///
  /// In en, this message translates to:
  /// **'About My Quran'**
  String get about_title;

  /// No description provided for @add_bookmark.
  ///
  /// In en, this message translates to:
  /// **'Add Bookmark'**
  String get add_bookmark;

  /// No description provided for @adhan_duas.
  ///
  /// In en, this message translates to:
  /// **'Adhan Duas'**
  String get adhan_duas;

  /// No description provided for @adhkar_and_hijri.
  ///
  /// In en, this message translates to:
  /// **'Azkar • Duas • Hijri Calendar'**
  String get adhkar_and_hijri;

  /// No description provided for @after_prayer_azkar.
  ///
  /// In en, this message translates to:
  /// **'After Prayer Azkar'**
  String get after_prayer_azkar;

  /// No description provided for @after_prayer_dhikr.
  ///
  /// In en, this message translates to:
  /// **'After Prayer Dhikr'**
  String get after_prayer_dhikr;

  /// No description provided for @app_features_title.
  ///
  /// In en, this message translates to:
  /// **'app features title'**
  String get app_features_title;

  /// No description provided for @app_info.
  ///
  /// In en, this message translates to:
  /// **'App Info'**
  String get app_info;

  /// No description provided for @app_name.
  ///
  /// In en, this message translates to:
  /// **'My Quran'**
  String get app_name;

  /// No description provided for @app_name_full.
  ///
  /// In en, this message translates to:
  /// **'app name full'**
  String get app_name_full;

  /// No description provided for @app_name_splash.
  ///
  /// In en, this message translates to:
  /// **'app name splash'**
  String get app_name_splash;

  /// No description provided for @app_subtitle.
  ///
  /// In en, this message translates to:
  /// **'app subtitle'**
  String get app_subtitle;

  /// No description provided for @app_version.
  ///
  /// In en, this message translates to:
  /// **'app version'**
  String get app_version;

  /// No description provided for @arabic.
  ///
  /// In en, this message translates to:
  /// **'Arabic'**
  String get arabic;

  /// No description provided for @arabic_channels.
  ///
  /// In en, this message translates to:
  /// **'arabic channels'**
  String get arabic_channels;

  /// No description provided for @arabicc.
  ///
  /// In en, this message translates to:
  /// **'arabicc'**
  String get arabicc;

  /// No description provided for @articles.
  ///
  /// In en, this message translates to:
  /// **'Articles'**
  String get articles;

  /// No description provided for @asr.
  ///
  /// In en, this message translates to:
  /// **'Asr'**
  String get asr;

  /// No description provided for @assalamu_alaikum.
  ///
  /// In en, this message translates to:
  /// **'Assalamu Alaikum,'**
  String get assalamu_alaikum;

  /// No description provided for @audio_with_notifications.
  ///
  /// In en, this message translates to:
  /// **'Listen with playback notifications'**
  String get audio_with_notifications;

  /// No description provided for @autoscroll_fast.
  ///
  /// In en, this message translates to:
  /// **'autoscroll fast'**
  String get autoscroll_fast;

  /// No description provided for @autoscroll_medium.
  ///
  /// In en, this message translates to:
  /// **'autoscroll medium'**
  String get autoscroll_medium;

  /// No description provided for @autoscroll_slow.
  ///
  /// In en, this message translates to:
  /// **'autoscroll slow'**
  String get autoscroll_slow;

  /// No description provided for @ayah.
  ///
  /// In en, this message translates to:
  /// **'Ayah'**
  String get ayah;

  /// No description provided for @ayahX.
  ///
  /// In en, this message translates to:
  /// **'Ayah {number}'**
  String ayahX(Object number);

  /// No description provided for @ayah_count_label.
  ///
  /// In en, this message translates to:
  /// **'ayah count label'**
  String get ayah_count_label;

  /// No description provided for @ayah_label.
  ///
  /// In en, this message translates to:
  /// **'ayah label'**
  String get ayah_label;

  /// No description provided for @ayahs.
  ///
  /// In en, this message translates to:
  /// **'Ayahs'**
  String get ayahs;

  /// No description provided for @azkar.
  ///
  /// In en, this message translates to:
  /// **'Azkar'**
  String get azkar;

  /// No description provided for @base_font_size.
  ///
  /// In en, this message translates to:
  /// **'base font size'**
  String get base_font_size;

  /// No description provided for @bidaya_nihaya.
  ///
  /// In en, this message translates to:
  /// **'bidaya nihaya'**
  String get bidaya_nihaya;

  /// No description provided for @book.
  ///
  /// In en, this message translates to:
  /// **'book'**
  String get book;

  /// No description provided for @book_reader_title.
  ///
  /// In en, this message translates to:
  /// **'Book Reader'**
  String get book_reader_title;

  /// No description provided for @bookmark_saved.
  ///
  /// In en, this message translates to:
  /// **'bookmark saved'**
  String get bookmark_saved;

  /// No description provided for @bookmarks.
  ///
  /// In en, this message translates to:
  /// **'Bookmarks'**
  String get bookmarks;

  /// No description provided for @books.
  ///
  /// In en, this message translates to:
  /// **'books'**
  String get books;

  /// No description provided for @booksHadiths.
  ///
  /// In en, this message translates to:
  /// **'booksHadiths'**
  String get booksHadiths;

  /// No description provided for @books_count.
  ///
  /// In en, this message translates to:
  /// **'{count} Books'**
  String books_count(Object count);

  /// No description provided for @books_hadiths.
  ///
  /// In en, this message translates to:
  /// **'books hadiths'**
  String get books_hadiths;

  /// No description provided for @children_ruqyah.
  ///
  /// In en, this message translates to:
  /// **'Children\'s Ruqyah'**
  String get children_ruqyah;

  /// No description provided for @choose_channel.
  ///
  /// In en, this message translates to:
  /// **'choose channel'**
  String get choose_channel;

  /// No description provided for @choose_language.
  ///
  /// In en, this message translates to:
  /// **'Choose Language'**
  String get choose_language;

  /// No description provided for @choose_scroll_speed.
  ///
  /// In en, this message translates to:
  /// **'choose scroll speed'**
  String get choose_scroll_speed;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @comprehensive_duas.
  ///
  /// In en, this message translates to:
  /// **'Comprehensive Duas'**
  String get comprehensive_duas;

  /// No description provided for @contact_email.
  ///
  /// In en, this message translates to:
  /// **'support@myquran.app'**
  String get contact_email;

  /// No description provided for @contact_us.
  ///
  /// In en, this message translates to:
  /// **'Contact Us'**
  String get contact_us;

  /// No description provided for @continue_reading.
  ///
  /// In en, this message translates to:
  /// **'Continue Reading'**
  String get continue_reading;

  /// No description provided for @copied_to_clipboard.
  ///
  /// In en, this message translates to:
  /// **'Copied to clipboard'**
  String get copied_to_clipboard;

  /// No description provided for @copy_hadith.
  ///
  /// In en, this message translates to:
  /// **'Copy Hadith'**
  String get copy_hadith;

  /// No description provided for @daily_reminders.
  ///
  /// In en, this message translates to:
  /// **'Daily Reminders'**
  String get daily_reminders;

  /// No description provided for @daily_worship_companion.
  ///
  /// In en, this message translates to:
  /// **'Your Daily Worship Companion'**
  String get daily_worship_companion;

  /// No description provided for @dark_mode.
  ///
  /// In en, this message translates to:
  /// **'Dark Mode'**
  String get dark_mode;

  /// No description provided for @days_ago.
  ///
  /// In en, this message translates to:
  /// **'{count} days ago'**
  String days_ago(String count);

  /// No description provided for @developer.
  ///
  /// In en, this message translates to:
  /// **'Developer'**
  String get developer;

  /// No description provided for @device_no_sensors.
  ///
  /// In en, this message translates to:
  /// **'device no sensors'**
  String get device_no_sensors;

  /// No description provided for @dhikr_and_surah_virtues.
  ///
  /// In en, this message translates to:
  /// **'Dhikr & Surah Virtues'**
  String get dhikr_and_surah_virtues;

  /// No description provided for @dhikr_virtues.
  ///
  /// In en, this message translates to:
  /// **'Dhikr Virtues'**
  String get dhikr_virtues;

  /// No description provided for @dhuhr.
  ///
  /// In en, this message translates to:
  /// **'Dhuhr'**
  String get dhuhr;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @enable_location.
  ///
  /// In en, this message translates to:
  /// **'Please enable location to find Qibla'**
  String get enable_location;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @english_channels.
  ///
  /// In en, this message translates to:
  /// **'english channels'**
  String get english_channels;

  /// No description provided for @english_translation.
  ///
  /// In en, this message translates to:
  /// **'english translation'**
  String get english_translation;

  /// No description provided for @englishh.
  ///
  /// In en, this message translates to:
  /// **'englishh'**
  String get englishh;

  /// No description provided for @error_bad_certificate.
  ///
  /// In en, this message translates to:
  /// **'error bad certificate'**
  String get error_bad_certificate;

  /// No description provided for @error_cancel.
  ///
  /// In en, this message translates to:
  /// **'error cancel'**
  String get error_cancel;

  /// No description provided for @error_connection_timeout.
  ///
  /// In en, this message translates to:
  /// **'Connection timeout, check your internet'**
  String get error_connection_timeout;

  /// No description provided for @error_general_api.
  ///
  /// In en, this message translates to:
  /// **'An error occurred, please try again'**
  String get error_general_api;

  /// No description provided for @error_no_internet.
  ///
  /// In en, this message translates to:
  /// **'No internet connection, please connect'**
  String get error_no_internet;

  /// No description provided for @error_not_found.
  ///
  /// In en, this message translates to:
  /// **'error not found'**
  String get error_not_found;

  /// No description provided for @error_occurred.
  ///
  /// In en, this message translates to:
  /// **'An error occurred'**
  String get error_occurred;

  /// No description provided for @error_reading_heading.
  ///
  /// In en, this message translates to:
  /// **'{error} error reading heading'**
  String error_reading_heading(String error);

  /// No description provided for @error_receive_timeout.
  ///
  /// In en, this message translates to:
  /// **'error receive timeout'**
  String get error_receive_timeout;

  /// No description provided for @error_send_timeout.
  ///
  /// In en, this message translates to:
  /// **'error send timeout'**
  String get error_send_timeout;

  /// No description provided for @error_server.
  ///
  /// In en, this message translates to:
  /// **'Server error, please try later'**
  String get error_server;

  /// No description provided for @error_unknown.
  ///
  /// In en, this message translates to:
  /// **'error unknown'**
  String get error_unknown;

  /// No description provided for @evening_azkar.
  ///
  /// In en, this message translates to:
  /// **'Evening Azkar'**
  String get evening_azkar;

  /// No description provided for @evening_dhikr.
  ///
  /// In en, this message translates to:
  /// **'Evening Dhikr'**
  String get evening_dhikr;

  /// No description provided for @evil_eye_azkar.
  ///
  /// In en, this message translates to:
  /// **'Evil Eye Ruqyah'**
  String get evil_eye_azkar;

  /// No description provided for @facing_makkah.
  ///
  /// In en, this message translates to:
  /// **'facing makkah'**
  String get facing_makkah;

  /// No description provided for @fajr.
  ///
  /// In en, this message translates to:
  /// **'Fajr'**
  String get fajr;

  /// No description provided for @faqs.
  ///
  /// In en, this message translates to:
  /// **'faqs'**
  String get faqs;

  /// No description provided for @favorites.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get favorites;

  /// No description provided for @feature_azkar_desc.
  ///
  /// In en, this message translates to:
  /// **'feature azkar desc'**
  String get feature_azkar_desc;

  /// No description provided for @feature_azkar_title.
  ///
  /// In en, this message translates to:
  /// **'feature azkar title'**
  String get feature_azkar_title;

  /// No description provided for @feature_hadiths_desc.
  ///
  /// In en, this message translates to:
  /// **'feature hadiths desc'**
  String get feature_hadiths_desc;

  /// No description provided for @feature_hadiths_title.
  ///
  /// In en, this message translates to:
  /// **'feature hadiths title'**
  String get feature_hadiths_title;

  /// No description provided for @feature_library_desc.
  ///
  /// In en, this message translates to:
  /// **'feature library desc'**
  String get feature_library_desc;

  /// No description provided for @feature_library_title.
  ///
  /// In en, this message translates to:
  /// **'feature library title'**
  String get feature_library_title;

  /// No description provided for @feature_prayer_desc.
  ///
  /// In en, this message translates to:
  /// **'feature prayer desc'**
  String get feature_prayer_desc;

  /// No description provided for @feature_prayer_title.
  ///
  /// In en, this message translates to:
  /// **'feature prayer title'**
  String get feature_prayer_title;

  /// No description provided for @feature_qibla_desc.
  ///
  /// In en, this message translates to:
  /// **'feature qibla desc'**
  String get feature_qibla_desc;

  /// No description provided for @feature_qibla_title.
  ///
  /// In en, this message translates to:
  /// **'feature qibla title'**
  String get feature_qibla_title;

  /// No description provided for @feature_quran_desc.
  ///
  /// In en, this message translates to:
  /// **'feature quran desc'**
  String get feature_quran_desc;

  /// No description provided for @feature_quran_title.
  ///
  /// In en, this message translates to:
  /// **'feature quran title'**
  String get feature_quran_title;

  /// No description provided for @feature_radio_desc.
  ///
  /// In en, this message translates to:
  /// **'feature radio desc'**
  String get feature_radio_desc;

  /// No description provided for @feature_radio_title.
  ///
  /// In en, this message translates to:
  /// **'feature radio title'**
  String get feature_radio_title;

  /// No description provided for @feature_videos_desc.
  ///
  /// In en, this message translates to:
  /// **'feature videos desc'**
  String get feature_videos_desc;

  /// No description provided for @feature_videos_title.
  ///
  /// In en, this message translates to:
  /// **'feature videos title'**
  String get feature_videos_title;

  /// No description provided for @feedback_empty_msg_error.
  ///
  /// In en, this message translates to:
  /// **'feedback empty msg error'**
  String get feedback_empty_msg_error;

  /// No description provided for @feedback_hint.
  ///
  /// In en, this message translates to:
  /// **'feedback hint'**
  String get feedback_hint;

  /// No description provided for @feedback_hint_write_here.
  ///
  /// In en, this message translates to:
  /// **'feedback hint write here'**
  String get feedback_hint_write_here;

  /// No description provided for @feedback_send.
  ///
  /// In en, this message translates to:
  /// **'feedback send'**
  String get feedback_send;

  /// No description provided for @feedback_success.
  ///
  /// In en, this message translates to:
  /// **'feedback success'**
  String get feedback_success;

  /// No description provided for @feedback_title.
  ///
  /// In en, this message translates to:
  /// **'feedback title'**
  String get feedback_title;

  /// No description provided for @fetching_location.
  ///
  /// In en, this message translates to:
  /// **'fetching location'**
  String get fetching_location;

  /// No description provided for @finding_qibla.
  ///
  /// In en, this message translates to:
  /// **'Finding Qibla Direction...'**
  String get finding_qibla;

  /// No description provided for @font_and_tajweed_control.
  ///
  /// In en, this message translates to:
  /// **'Full control over font and tajweed colors'**
  String get font_and_tajweed_control;

  /// No description provided for @font_size.
  ///
  /// In en, this message translates to:
  /// **'Font Size'**
  String get font_size;

  /// No description provided for @font_type.
  ///
  /// In en, this message translates to:
  /// **'Font Type'**
  String get font_type;

  /// No description provided for @food_drink_azkar.
  ///
  /// In en, this message translates to:
  /// **'Food & Drink Dhikr'**
  String get food_drink_azkar;

  /// No description provided for @friday_short.
  ///
  /// In en, this message translates to:
  /// **'Fri'**
  String get friday_short;

  /// No description provided for @funeral_duas.
  ///
  /// In en, this message translates to:
  /// **'Funeral Duas'**
  String get funeral_duas;

  /// No description provided for @general_appearance.
  ///
  /// In en, this message translates to:
  /// **'general appearance'**
  String get general_appearance;

  /// No description provided for @general_duas.
  ///
  /// In en, this message translates to:
  /// **'General Duas'**
  String get general_duas;

  /// No description provided for @ghunnah.
  ///
  /// In en, this message translates to:
  /// **'Ghunnah (Nasalization)'**
  String get ghunnah;

  /// No description provided for @gregorian_calendar.
  ///
  /// In en, this message translates to:
  /// **'gregorian calendar'**
  String get gregorian_calendar;

  /// No description provided for @gregorian_calendar_summary.
  ///
  /// In en, this message translates to:
  /// **'Gregorian Calendar for {year} AD'**
  String gregorian_calendar_summary(Object year);

  /// No description provided for @gregorian_date.
  ///
  /// In en, this message translates to:
  /// **'Gregorian Date'**
  String get gregorian_date;

  /// No description provided for @gregorian_suffix.
  ///
  /// In en, this message translates to:
  /// **'AD'**
  String get gregorian_suffix;

  /// No description provided for @hadith.
  ///
  /// In en, this message translates to:
  /// **'hadith'**
  String get hadith;

  /// No description provided for @hadith_copied.
  ///
  /// In en, this message translates to:
  /// **'Hadith copied to clipboard'**
  String get hadith_copied;

  /// No description provided for @hadith_number_label.
  ///
  /// In en, this message translates to:
  /// **'Hadith {number}'**
  String hadith_number_label(String number);

  /// No description provided for @hadith_of_the_day.
  ///
  /// In en, this message translates to:
  /// **'Hadith of the Day'**
  String get hadith_of_the_day;

  /// No description provided for @hadiths.
  ///
  /// In en, this message translates to:
  /// **'hadiths'**
  String get hadiths;

  /// No description provided for @hajj_umrah_duas.
  ///
  /// In en, this message translates to:
  /// **'Hajj & Umrah Duas'**
  String get hajj_umrah_duas;

  /// No description provided for @hijri_calendar.
  ///
  /// In en, this message translates to:
  /// **'hijri calendar'**
  String get hijri_calendar;

  /// No description provided for @hijri_calendar_summary.
  ///
  /// In en, this message translates to:
  /// **'Hijri Calendar for {year} AH'**
  String hijri_calendar_summary(Object year);

  /// No description provided for @hijri_date.
  ///
  /// In en, this message translates to:
  /// **'Hijri Date'**
  String get hijri_date;

  /// No description provided for @hijri_month_1.
  ///
  /// In en, this message translates to:
  /// **'Muharram'**
  String get hijri_month_1;

  /// No description provided for @hijri_month_10.
  ///
  /// In en, this message translates to:
  /// **'Shawwal'**
  String get hijri_month_10;

  /// No description provided for @hijri_month_11.
  ///
  /// In en, this message translates to:
  /// **'Dhu al-Qi\'dah'**
  String get hijri_month_11;

  /// No description provided for @hijri_month_12.
  ///
  /// In en, this message translates to:
  /// **'Dhu al-Hijjah'**
  String get hijri_month_12;

  /// No description provided for @hijri_month_2.
  ///
  /// In en, this message translates to:
  /// **'Safar'**
  String get hijri_month_2;

  /// No description provided for @hijri_month_3.
  ///
  /// In en, this message translates to:
  /// **'Rabi\' al-Awwal'**
  String get hijri_month_3;

  /// No description provided for @hijri_month_4.
  ///
  /// In en, this message translates to:
  /// **'Rabi\' al-Thani'**
  String get hijri_month_4;

  /// No description provided for @hijri_month_5.
  ///
  /// In en, this message translates to:
  /// **'Jumada al-Ula'**
  String get hijri_month_5;

  /// No description provided for @hijri_month_6.
  ///
  /// In en, this message translates to:
  /// **'Jumada al-Akhira'**
  String get hijri_month_6;

  /// No description provided for @hijri_month_7.
  ///
  /// In en, this message translates to:
  /// **'Rajab'**
  String get hijri_month_7;

  /// No description provided for @hijri_month_8.
  ///
  /// In en, this message translates to:
  /// **'Sha\'ban'**
  String get hijri_month_8;

  /// No description provided for @hijri_month_9.
  ///
  /// In en, this message translates to:
  /// **'Ramadan'**
  String get hijri_month_9;

  /// No description provided for @hijri_suffix.
  ///
  /// In en, this message translates to:
  /// **'AH'**
  String get hijri_suffix;

  /// No description provided for @holy_quran.
  ///
  /// In en, this message translates to:
  /// **'Holy Quran'**
  String get holy_quran;

  /// No description provided for @home_azkar.
  ///
  /// In en, this message translates to:
  /// **'Home Dhikr'**
  String get home_azkar;

  /// No description provided for @idgham.
  ///
  /// In en, this message translates to:
  /// **'Idgham (Merging)'**
  String get idgham;

  /// No description provided for @ikhfa.
  ///
  /// In en, this message translates to:
  /// **'Ikhfa (Hiding)'**
  String get ikhfa;

  /// No description provided for @increase_me_knowledge.
  ///
  /// In en, this message translates to:
  /// **'And say, \'My Lord, increase me in knowledge\''**
  String get increase_me_knowledge;

  /// No description provided for @iqlab.
  ///
  /// In en, this message translates to:
  /// **'Iqlab (Conversion)'**
  String get iqlab;

  /// No description provided for @isha.
  ///
  /// In en, this message translates to:
  /// **'Isha'**
  String get isha;

  /// No description provided for @islamic_content.
  ///
  /// In en, this message translates to:
  /// **'Islamic Content'**
  String get islamic_content;

  /// No description provided for @juz.
  ///
  /// In en, this message translates to:
  /// **'Juz'**
  String get juz;

  /// No description provided for @juzX.
  ///
  /// In en, this message translates to:
  /// **'Juz {number}'**
  String juzX(Object number);

  /// No description provided for @juzs.
  ///
  /// In en, this message translates to:
  /// **'Juzs'**
  String get juzs;

  /// No description provided for @khutab.
  ///
  /// In en, this message translates to:
  /// **'khutab'**
  String get khutab;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @language_title.
  ///
  /// In en, this message translates to:
  /// **'language title'**
  String get language_title;

  /// No description provided for @last_ayah_read.
  ///
  /// In en, this message translates to:
  /// **'Last Ayah Read'**
  String get last_ayah_read;

  /// No description provided for @last_read.
  ///
  /// In en, this message translates to:
  /// **'Last Read'**
  String get last_read;

  /// No description provided for @last_reading_saved.
  ///
  /// In en, this message translates to:
  /// **'Last reading saved automatically'**
  String get last_reading_saved;

  /// No description provided for @library.
  ///
  /// In en, this message translates to:
  /// **'Library'**
  String get library;

  /// No description provided for @light_mode.
  ///
  /// In en, this message translates to:
  /// **'Light Mode'**
  String get light_mode;

  /// No description provided for @live_stream.
  ///
  /// In en, this message translates to:
  /// **'Live Stream'**
  String get live_stream;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get loading;

  /// No description provided for @location_permission_denied.
  ///
  /// In en, this message translates to:
  /// **'Location permission denied'**
  String get location_permission_denied;

  /// No description provided for @location_placeholder.
  ///
  /// In en, this message translates to:
  /// **'Cairo, Egypt'**
  String get location_placeholder;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @madda.
  ///
  /// In en, this message translates to:
  /// **'Madd Rules (Prolongation)'**
  String get madda;

  /// No description provided for @maghrib.
  ///
  /// In en, this message translates to:
  /// **'Maghrib'**
  String get maghrib;

  /// No description provided for @makkah.
  ///
  /// In en, this message translates to:
  /// **'makkah'**
  String get makkah;

  /// No description provided for @meaning_of_dua.
  ///
  /// In en, this message translates to:
  /// **'Meaning of Dua'**
  String get meaning_of_dua;

  /// No description provided for @mecca.
  ///
  /// In en, this message translates to:
  /// **'Mecca'**
  String get mecca;

  /// No description provided for @meccan.
  ///
  /// In en, this message translates to:
  /// **'Meccan'**
  String get meccan;

  /// No description provided for @medina.
  ///
  /// In en, this message translates to:
  /// **'Medina'**
  String get medina;

  /// No description provided for @medinan.
  ///
  /// In en, this message translates to:
  /// **'Medinan'**
  String get medinan;

  /// No description provided for @monday_short.
  ///
  /// In en, this message translates to:
  /// **'Mon'**
  String get monday_short;

  /// No description provided for @months_ago.
  ///
  /// In en, this message translates to:
  /// **'{count} months ago'**
  String months_ago(String count);

  /// No description provided for @more_videos.
  ///
  /// In en, this message translates to:
  /// **'more videos'**
  String get more_videos;

  /// No description provided for @morning_azkar.
  ///
  /// In en, this message translates to:
  /// **'Morning Azkar'**
  String get morning_azkar;

  /// No description provided for @morning_dhikr.
  ///
  /// In en, this message translates to:
  /// **'Morning Dhikr'**
  String get morning_dhikr;

  /// No description provided for @mosque_azkar.
  ///
  /// In en, this message translates to:
  /// **'Mosque Dhikr'**
  String get mosque_azkar;

  /// No description provided for @names_allah.
  ///
  /// In en, this message translates to:
  /// **'names allah'**
  String get names_allah;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @next_prayer.
  ///
  /// In en, this message translates to:
  /// **'Next Prayer'**
  String get next_prayer;

  /// No description provided for @no_book_data.
  ///
  /// In en, this message translates to:
  /// **'no book data'**
  String get no_book_data;

  /// No description provided for @no_bookmarks.
  ///
  /// In en, this message translates to:
  /// **'No bookmarks saved yet'**
  String get no_bookmarks;

  /// No description provided for @no_data_available.
  ///
  /// In en, this message translates to:
  /// **'no data available'**
  String get no_data_available;

  /// No description provided for @no_description_available.
  ///
  /// In en, this message translates to:
  /// **'No description available'**
  String get no_description_available;

  /// No description provided for @no_favorites.
  ///
  /// In en, this message translates to:
  /// **'No favorites yet'**
  String get no_favorites;

  /// No description provided for @no_internet.
  ///
  /// In en, this message translates to:
  /// **'No internet connection'**
  String get no_internet;

  /// No description provided for @no_internet_connection.
  ///
  /// In en, this message translates to:
  /// **'no internet connection'**
  String get no_internet_connection;

  /// No description provided for @no_pdf_content.
  ///
  /// In en, this message translates to:
  /// **'No PDF content available'**
  String get no_pdf_content;

  /// No description provided for @no_search_results.
  ///
  /// In en, this message translates to:
  /// **'no search results'**
  String get no_search_results;

  /// No description provided for @no_videos.
  ///
  /// In en, this message translates to:
  /// **'no videos'**
  String get no_videos;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @now_playing.
  ///
  /// In en, this message translates to:
  /// **'Now Playing'**
  String get now_playing;

  /// No description provided for @number_of_hadiths.
  ///
  /// In en, this message translates to:
  /// **'number of hadiths'**
  String get number_of_hadiths;

  /// No description provided for @other_rules.
  ///
  /// In en, this message translates to:
  /// **'Other Rules'**
  String get other_rules;

  /// No description provided for @page_x_of_y.
  ///
  /// In en, this message translates to:
  /// **'Page {current} of {total}'**
  String page_x_of_y(Object current, Object total);

  /// No description provided for @please_check_network.
  ///
  /// In en, this message translates to:
  /// **'please check network'**
  String get please_check_network;

  /// No description provided for @prayer_alerts.
  ///
  /// In en, this message translates to:
  /// **'Prayer Alerts'**
  String get prayer_alerts;

  /// No description provided for @prayer_features.
  ///
  /// In en, this message translates to:
  /// **'Prayer Times • Adhan • Qibla'**
  String get prayer_features;

  /// No description provided for @prayer_notification_body.
  ///
  /// In en, this message translates to:
  /// **'It\'s time for {prayer} prayer in {location}'**
  String prayer_notification_body(Object location, Object prayer);

  /// No description provided for @prayer_notification_title.
  ///
  /// In en, this message translates to:
  /// **'Time for {prayer}'**
  String prayer_notification_title(Object prayer);

  /// No description provided for @prayer_times.
  ///
  /// In en, this message translates to:
  /// **'Prayer Times'**
  String get prayer_times;

  /// No description provided for @previous.
  ///
  /// In en, this message translates to:
  /// **'previous'**
  String get previous;

  /// No description provided for @privacy_changes_content.
  ///
  /// In en, this message translates to:
  /// **'privacy changes content'**
  String get privacy_changes_content;

  /// No description provided for @privacy_changes_title.
  ///
  /// In en, this message translates to:
  /// **'privacy changes title'**
  String get privacy_changes_title;

  /// No description provided for @privacy_contact_content.
  ///
  /// In en, this message translates to:
  /// **'privacy contact content'**
  String get privacy_contact_content;

  /// No description provided for @privacy_contact_title.
  ///
  /// In en, this message translates to:
  /// **'privacy contact title'**
  String get privacy_contact_title;

  /// No description provided for @privacy_description.
  ///
  /// In en, this message translates to:
  /// **'Your privacy is important to us. We do not collect any personal data without your consent.'**
  String get privacy_description;

  /// No description provided for @privacy_internet_content.
  ///
  /// In en, this message translates to:
  /// **'privacy internet content'**
  String get privacy_internet_content;

  /// No description provided for @privacy_internet_title.
  ///
  /// In en, this message translates to:
  /// **'privacy internet title'**
  String get privacy_internet_title;

  /// No description provided for @privacy_intro_content.
  ///
  /// In en, this message translates to:
  /// **'privacy intro content'**
  String get privacy_intro_content;

  /// No description provided for @privacy_intro_title.
  ///
  /// In en, this message translates to:
  /// **'privacy intro title'**
  String get privacy_intro_title;

  /// No description provided for @privacy_last_updated.
  ///
  /// In en, this message translates to:
  /// **'privacy last updated'**
  String get privacy_last_updated;

  /// No description provided for @privacy_location_content.
  ///
  /// In en, this message translates to:
  /// **'privacy location content'**
  String get privacy_location_content;

  /// No description provided for @privacy_location_title.
  ///
  /// In en, this message translates to:
  /// **'privacy location title'**
  String get privacy_location_title;

  /// No description provided for @privacy_policy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacy_policy;

  /// No description provided for @privacy_policy_title.
  ///
  /// In en, this message translates to:
  /// **'privacy policy title'**
  String get privacy_policy_title;

  /// No description provided for @privacy_security_content.
  ///
  /// In en, this message translates to:
  /// **'privacy security content'**
  String get privacy_security_content;

  /// No description provided for @privacy_security_title.
  ///
  /// In en, this message translates to:
  /// **'privacy security title'**
  String get privacy_security_title;

  /// No description provided for @privacy_storage_content.
  ///
  /// In en, this message translates to:
  /// **'privacy storage content'**
  String get privacy_storage_content;

  /// No description provided for @privacy_storage_title.
  ///
  /// In en, this message translates to:
  /// **'privacy storage title'**
  String get privacy_storage_title;

  /// No description provided for @prophets_duas.
  ///
  /// In en, this message translates to:
  /// **'Prophets\' Duas'**
  String get prophets_duas;

  /// No description provided for @qalaqah.
  ///
  /// In en, this message translates to:
  /// **'Qalaqah (Echoing/Vibration)'**
  String get qalaqah;

  /// No description provided for @qibla.
  ///
  /// In en, this message translates to:
  /// **'Qibla'**
  String get qibla;

  /// No description provided for @qibla_direction.
  ///
  /// In en, this message translates to:
  /// **'Qibla Direction'**
  String get qibla_direction;

  /// No description provided for @quran_radio.
  ///
  /// In en, this message translates to:
  /// **'quran radio'**
  String get quran_radio;

  /// No description provided for @quran_stations.
  ///
  /// In en, this message translates to:
  /// **'Quran Radio Stations'**
  String get quran_stations;

  /// No description provided for @quran_virtues.
  ///
  /// In en, this message translates to:
  /// **'Quran Virtues'**
  String get quran_virtues;

  /// No description provided for @rabbana_duas.
  ///
  /// In en, this message translates to:
  /// **'Rabbana Duas'**
  String get rabbana_duas;

  /// No description provided for @radio.
  ///
  /// In en, this message translates to:
  /// **'Radio'**
  String get radio;

  /// No description provided for @rate_app.
  ///
  /// In en, this message translates to:
  /// **'Rate App'**
  String get rate_app;

  /// No description provided for @read_article.
  ///
  /// In en, this message translates to:
  /// **'Read Article'**
  String get read_article;

  /// No description provided for @read_khotba.
  ///
  /// In en, this message translates to:
  /// **'Read Sermon'**
  String get read_khotba;

  /// No description provided for @read_more.
  ///
  /// In en, this message translates to:
  /// **'Read More'**
  String get read_more;

  /// No description provided for @read_quran_your_way.
  ///
  /// In en, this message translates to:
  /// **'Read Quran Your Way'**
  String get read_quran_your_way;

  /// No description provided for @reading_settings.
  ///
  /// In en, this message translates to:
  /// **'Reading Settings'**
  String get reading_settings;

  /// No description provided for @remaining.
  ///
  /// In en, this message translates to:
  /// **'Remaining'**
  String get remaining;

  /// No description provided for @remove_bookmark.
  ///
  /// In en, this message translates to:
  /// **'Remove Bookmark'**
  String get remove_bookmark;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @ruqyah_sharia.
  ///
  /// In en, this message translates to:
  /// **'Ruqyah Sharia'**
  String get ruqyah_sharia;

  /// No description provided for @sajda.
  ///
  /// In en, this message translates to:
  /// **'Sajda'**
  String get sajda;

  /// No description provided for @sajda_label.
  ///
  /// In en, this message translates to:
  /// **' ۩ (Sajda)'**
  String get sajda_label;

  /// No description provided for @saturday_short.
  ///
  /// In en, this message translates to:
  /// **'Sat'**
  String get saturday_short;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @search_and_understand.
  ///
  /// In en, this message translates to:
  /// **'Search and Understand Deeply'**
  String get search_and_understand;

  /// No description provided for @search_books.
  ///
  /// In en, this message translates to:
  /// **'Search books...'**
  String get search_books;

  /// No description provided for @search_by_surah_or_verse.
  ///
  /// In en, this message translates to:
  /// **'Search by Surah or Ayah number'**
  String get search_by_surah_or_verse;

  /// No description provided for @search_hint.
  ///
  /// In en, this message translates to:
  /// **'Search in Holy Quran...'**
  String get search_hint;

  /// No description provided for @search_placeholder.
  ///
  /// In en, this message translates to:
  /// **'Search surah or ayah...'**
  String get search_placeholder;

  /// No description provided for @search_start_msg.
  ///
  /// In en, this message translates to:
  /// **'search start msg'**
  String get search_start_msg;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @share_app.
  ///
  /// In en, this message translates to:
  /// **'Share App'**
  String get share_app;

  /// No description provided for @share_link.
  ///
  /// In en, this message translates to:
  /// **'Share Link'**
  String get share_link;

  /// No description provided for @share_verses.
  ///
  /// In en, this message translates to:
  /// **'Share Verses Easily'**
  String get share_verses;

  /// No description provided for @share_video.
  ///
  /// In en, this message translates to:
  /// **'Share as Video'**
  String get share_video;

  /// No description provided for @short_description_placeholder.
  ///
  /// In en, this message translates to:
  /// **'short description placeholder'**
  String get short_description_placeholder;

  /// No description provided for @sleep_ruqyah.
  ///
  /// In en, this message translates to:
  /// **'Sleep Ruqyah'**
  String get sleep_ruqyah;

  /// No description provided for @sleeping_azkar.
  ///
  /// In en, this message translates to:
  /// **'Sleeping Azkar'**
  String get sleeping_azkar;

  /// No description provided for @sleeping_dhikr.
  ///
  /// In en, this message translates to:
  /// **'Sleeping Dhikr'**
  String get sleeping_dhikr;

  /// No description provided for @soon_inshaallah.
  ///
  /// In en, this message translates to:
  /// **'Soon InshAllah'**
  String get soon_inshaallah;

  /// No description provided for @start_now.
  ///
  /// In en, this message translates to:
  /// **'Start Now'**
  String get start_now;

  /// No description provided for @start_searching_now.
  ///
  /// In en, this message translates to:
  /// **'start searching now'**
  String get start_searching_now;

  /// No description provided for @stories.
  ///
  /// In en, this message translates to:
  /// **'stories'**
  String get stories;

  /// No description provided for @story.
  ///
  /// In en, this message translates to:
  /// **'story'**
  String get story;

  /// No description provided for @subscribers_count.
  ///
  /// In en, this message translates to:
  /// **'{count} subscribers count'**
  String subscribers_count(String count);

  /// No description provided for @sunday_short.
  ///
  /// In en, this message translates to:
  /// **'Sun'**
  String get sunday_short;

  /// No description provided for @sunrise.
  ///
  /// In en, this message translates to:
  /// **'Sunrise'**
  String get sunrise;

  /// No description provided for @surahX.
  ///
  /// In en, this message translates to:
  /// **'Surah {number}'**
  String surahX(Object number);

  /// No description provided for @surah_details.
  ///
  /// In en, this message translates to:
  /// **'Surah Details'**
  String get surah_details;

  /// No description provided for @surah_info_placeholder.
  ///
  /// In en, this message translates to:
  /// **'surah info placeholder'**
  String get surah_info_placeholder;

  /// No description provided for @surah_name_placeholder.
  ///
  /// In en, this message translates to:
  /// **'surah name placeholder'**
  String get surah_name_placeholder;

  /// No description provided for @surahs.
  ///
  /// In en, this message translates to:
  /// **'Surahs'**
  String get surahs;

  /// No description provided for @tafsir_ar_en.
  ///
  /// In en, this message translates to:
  /// **'Arabic and English Tafsir'**
  String get tafsir_ar_en;

  /// No description provided for @tafsir_error.
  ///
  /// In en, this message translates to:
  /// **'tafsir error'**
  String get tafsir_error;

  /// No description provided for @tafsir_label.
  ///
  /// In en, this message translates to:
  /// **'Tafsir:'**
  String get tafsir_label;

  /// No description provided for @tafsir_moyassar.
  ///
  /// In en, this message translates to:
  /// **'tafsir moyassar'**
  String get tafsir_moyassar;

  /// No description provided for @tafsir_not_available.
  ///
  /// In en, this message translates to:
  /// **'tafsir not available'**
  String get tafsir_not_available;

  /// No description provided for @tajweed_color_guide.
  ///
  /// In en, this message translates to:
  /// **'Tajweed Color Guide'**
  String get tajweed_color_guide;

  /// No description provided for @tajweed_examples.
  ///
  /// In en, this message translates to:
  /// **'tajweed examples'**
  String get tajweed_examples;

  /// No description provided for @tajweed_ghunnah_desc.
  ///
  /// In en, this message translates to:
  /// **'tajweed ghunnah desc'**
  String get tajweed_ghunnah_desc;

  /// No description provided for @tajweed_ghunnah_example_1.
  ///
  /// In en, this message translates to:
  /// **'tajweed ghunnah example 1'**
  String get tajweed_ghunnah_example_1;

  /// No description provided for @tajweed_ghunnah_example_2.
  ///
  /// In en, this message translates to:
  /// **'tajweed ghunnah example 2'**
  String get tajweed_ghunnah_example_2;

  /// No description provided for @tajweed_ghunnah_title.
  ///
  /// In en, this message translates to:
  /// **'tajweed ghunnah title'**
  String get tajweed_ghunnah_title;

  /// No description provided for @tajweed_guide.
  ///
  /// In en, this message translates to:
  /// **'Tajweed Rules Guide'**
  String get tajweed_guide;

  /// No description provided for @tajweed_guide_intro.
  ///
  /// In en, this message translates to:
  /// **'tajweed guide intro'**
  String get tajweed_guide_intro;

  /// No description provided for @tajweed_ikhfa_desc.
  ///
  /// In en, this message translates to:
  /// **'tajweed ikhfa desc'**
  String get tajweed_ikhfa_desc;

  /// No description provided for @tajweed_ikhfa_example_1.
  ///
  /// In en, this message translates to:
  /// **'tajweed ikhfa example 1'**
  String get tajweed_ikhfa_example_1;

  /// No description provided for @tajweed_ikhfa_example_2.
  ///
  /// In en, this message translates to:
  /// **'tajweed ikhfa example 2'**
  String get tajweed_ikhfa_example_2;

  /// No description provided for @tajweed_ikhfa_title.
  ///
  /// In en, this message translates to:
  /// **'tajweed ikhfa title'**
  String get tajweed_ikhfa_title;

  /// No description provided for @tajweed_iqlab_desc.
  ///
  /// In en, this message translates to:
  /// **'tajweed iqlab desc'**
  String get tajweed_iqlab_desc;

  /// No description provided for @tajweed_iqlab_example_1.
  ///
  /// In en, this message translates to:
  /// **'tajweed iqlab example 1'**
  String get tajweed_iqlab_example_1;

  /// No description provided for @tajweed_iqlab_title.
  ///
  /// In en, this message translates to:
  /// **'tajweed iqlab title'**
  String get tajweed_iqlab_title;

  /// No description provided for @tajweed_madd_desc.
  ///
  /// In en, this message translates to:
  /// **'tajweed madd desc'**
  String get tajweed_madd_desc;

  /// No description provided for @tajweed_madd_example_1.
  ///
  /// In en, this message translates to:
  /// **'tajweed madd example 1'**
  String get tajweed_madd_example_1;

  /// No description provided for @tajweed_madd_example_2.
  ///
  /// In en, this message translates to:
  /// **'tajweed madd example 2'**
  String get tajweed_madd_example_2;

  /// No description provided for @tajweed_madd_example_3.
  ///
  /// In en, this message translates to:
  /// **'tajweed madd example 3'**
  String get tajweed_madd_example_3;

  /// No description provided for @tajweed_madd_title.
  ///
  /// In en, this message translates to:
  /// **'tajweed madd title'**
  String get tajweed_madd_title;

  /// No description provided for @tajweed_other_desc.
  ///
  /// In en, this message translates to:
  /// **'tajweed other desc'**
  String get tajweed_other_desc;

  /// No description provided for @tajweed_other_example_1.
  ///
  /// In en, this message translates to:
  /// **'tajweed other example 1'**
  String get tajweed_other_example_1;

  /// No description provided for @tajweed_other_example_2.
  ///
  /// In en, this message translates to:
  /// **'tajweed other example 2'**
  String get tajweed_other_example_2;

  /// No description provided for @tajweed_other_example_3.
  ///
  /// In en, this message translates to:
  /// **'tajweed other example 3'**
  String get tajweed_other_example_3;

  /// No description provided for @tajweed_other_title.
  ///
  /// In en, this message translates to:
  /// **'tajweed other title'**
  String get tajweed_other_title;

  /// No description provided for @tajweed_qalaqah_desc.
  ///
  /// In en, this message translates to:
  /// **'tajweed qalaqah desc'**
  String get tajweed_qalaqah_desc;

  /// No description provided for @tajweed_qalaqah_example_1.
  ///
  /// In en, this message translates to:
  /// **'tajweed qalaqah example 1'**
  String get tajweed_qalaqah_example_1;

  /// No description provided for @tajweed_qalaqah_title.
  ///
  /// In en, this message translates to:
  /// **'tajweed qalaqah title'**
  String get tajweed_qalaqah_title;

  /// No description provided for @tajweed_rules_summary.
  ///
  /// In en, this message translates to:
  /// **'Guide to colors used for Tajweed rules'**
  String get tajweed_rules_summary;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// No description provided for @thursday_short.
  ///
  /// In en, this message translates to:
  /// **'Thu'**
  String get thursday_short;

  /// No description provided for @tilt_degree.
  ///
  /// In en, this message translates to:
  /// **'tilt degree'**
  String get tilt_degree;

  /// No description provided for @today_label.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today_label;

  /// No description provided for @toilet_azkar.
  ///
  /// In en, this message translates to:
  /// **'Toilet Dhikr'**
  String get toilet_azkar;

  /// No description provided for @translation_not_available.
  ///
  /// In en, this message translates to:
  /// **'translation not available'**
  String get translation_not_available;

  /// No description provided for @try_again.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get try_again;

  /// No description provided for @tuesday_short.
  ///
  /// In en, this message translates to:
  /// **'Tue'**
  String get tuesday_short;

  /// No description provided for @unknown_label.
  ///
  /// In en, this message translates to:
  /// **'unknown label'**
  String get unknown_label;

  /// No description provided for @user_name_placeholder.
  ///
  /// In en, this message translates to:
  /// **'My Quran ✨'**
  String get user_name_placeholder;

  /// No description provided for @various_duas.
  ///
  /// In en, this message translates to:
  /// **'Various Duas'**
  String get various_duas;

  /// No description provided for @version.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get version;

  /// No description provided for @video.
  ///
  /// In en, this message translates to:
  /// **'video'**
  String get video;

  /// No description provided for @video_download_error.
  ///
  /// In en, this message translates to:
  /// **'Failed to download video or permission denied'**
  String get video_download_error;

  /// No description provided for @video_download_success.
  ///
  /// In en, this message translates to:
  /// **'Video saved to downloads folder successfully ✅'**
  String get video_download_success;

  /// No description provided for @videos.
  ///
  /// In en, this message translates to:
  /// **'videos'**
  String get videos;

  /// No description provided for @videos_count_label.
  ///
  /// In en, this message translates to:
  /// **'{count} videos count label'**
  String videos_count_label(String count);

  /// No description provided for @view_as_mushaf.
  ///
  /// In en, this message translates to:
  /// **'view as mushaf'**
  String get view_as_mushaf;

  /// No description provided for @view_khotba.
  ///
  /// In en, this message translates to:
  /// **'view khotba'**
  String get view_khotba;

  /// No description provided for @view_modes.
  ///
  /// In en, this message translates to:
  /// **'View by Ayah, Surah or Juz'**
  String get view_modes;

  /// No description provided for @wait_loading_quran.
  ///
  /// In en, this message translates to:
  /// **'wait loading quran'**
  String get wait_loading_quran;

  /// No description provided for @wake_up_azkar.
  ///
  /// In en, this message translates to:
  /// **'Wake Up Dhikr'**
  String get wake_up_azkar;

  /// No description provided for @wednesday_short.
  ///
  /// In en, this message translates to:
  /// **'Wed'**
  String get wednesday_short;

  /// No description provided for @wudu_azkar.
  ///
  /// In en, this message translates to:
  /// **'Wudu Dhikr'**
  String get wudu_azkar;

  /// No description provided for @years_ago.
  ///
  /// In en, this message translates to:
  /// **'{count} years ago'**
  String years_ago(String count);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
