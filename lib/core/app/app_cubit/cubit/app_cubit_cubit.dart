import 'package:my_quran/core/services/shared_pref/pref_keys.dart';
import 'package:my_quran/core/services/shared_pref/shared_pref.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_cubit_cubit.freezed.dart';

class AppCubit extends Cubit<AppCubitState> {
  AppCubit() : super(const AppCubitState.initial()) {
    getSavedSettings();
  }

  String currentLangCode = 'ar';
  String currentFontFamily = 'Cairo';
  String fontAr = 'Cairo';
  String fontEn = 'Montserrat';
  double fontSize = 24.0;

  Future<void> getSavedSettings() async {
    getSavedLanguage();
    getSavedFont();
    getSavedFontSize();
  }

  void getSavedFont() {
    fontAr = SharedPref().getString(PrefKeys.fontFamilyAr) ?? 'Cairo';
    fontEn = SharedPref().getString(PrefKeys.fontFamilyEn) ?? 'Montserrat';
    updateCurrentFont();
  }

  void getSavedFontSize() {
    fontSize = SharedPref().getDouble(PrefKeys.fontSize) ?? 24.0;
  }

  void updateCurrentFont() {
    currentFontFamily = currentLangCode == 'ar' ? fontAr : fontEn;
  }

  void getSavedLanguage() {
    final result = SharedPref().getBoolean(PrefKeys.language) == false
        ? "en"
        : "ar";
    currentLangCode = result;
    emit(
      AppCubitState.languageChange(
        locale: Locale(currentLangCode),
        fontFamily: currentFontFamily,
        fontSize: fontSize,
      ),
    );
  }

  Future<void> changeLanguage(String langCode) async {
    bool isArabic = langCode != 'ar' ? true : false;
    // مثال حفظ
    isArabic = !isArabic;
    await SharedPref().setBoolean(PrefKeys.language, isArabic);
    getSavedLanguage();
    currentLangCode = langCode;
    updateCurrentFont();
    emit(
      AppCubitState.languageChange(
        locale: Locale(currentLangCode),
        fontFamily: currentFontFamily,
        fontSize: fontSize,
      ),
    );
  }

  Future<void> changeFont(String fontFamily) async {
    if (currentLangCode == 'ar') {
      fontAr = fontFamily;
      await SharedPref().setString(PrefKeys.fontFamilyAr, fontFamily);
    } else {
      fontEn = fontFamily;
      await SharedPref().setString(PrefKeys.fontFamilyEn, fontFamily);
    }
    updateCurrentFont();
    emit(
      AppCubitState.languageChange(
        locale: Locale(currentLangCode),
        fontFamily: currentFontFamily,
        fontSize: fontSize,
      ),
    );
  }

  Future<void> changeFontSize(double size) async {
    fontSize = size;
    await SharedPref().setDouble(PrefKeys.fontSize, size);
    emit(
      AppCubitState.languageChange(
        locale: Locale(currentLangCode),
        fontFamily: currentFontFamily,
        fontSize: fontSize,
      ),
    );
  }

  Future toArabic() => changeLanguage('ar');
  Future toEnglish() => changeLanguage('en');
}

@freezed
class AppCubitState with _$AppCubitState {
  /// ```dart

  const factory AppCubitState.initial() = _Initial;
  const factory AppCubitState.languageChange({
    required Locale locale,
    required String fontFamily,
    @Default(24.0) double fontSize,
  }) = _LanguageChangeState;
}
