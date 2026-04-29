import 'package:my_quran/core/app/app_cubit/cubit/app_cubit_cubit.dart';
import 'package:my_quran/core/style/colors/colors_manager.dart';
import 'package:my_quran/core/style/fonts/font_weight_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:ui';

class TextStyles {
  static TextStyle _getFont(
    BuildContext context, {
    required double fontSize,
    required FontWeight fontWeight,
    required Color color,
  }) {
    // Use read to get current font family from Cubit
    final fontFamily = context.read<AppCubit>().currentFontFamily;
    return GoogleFonts.getFont(
      fontFamily,
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
    );
  }

  static TextStyle black12w500(BuildContext context) {
    return _getFont(
      context,
      fontSize: responsiveSize(context, fontsize: 12),
      fontWeight: FontWeightHelper.medium,
      color: ColorsManger.black,
    );
  }

  static TextStyle black14w400(BuildContext context) {
    return _getFont(
      context,
      fontSize: responsiveSize(context, fontsize: 14),
      fontWeight: FontWeightHelper.normal,
      color: ColorsManger.black,
    );
  }

  static TextStyle black14w500(BuildContext context) {
    return _getFont(
      context,
      fontSize: responsiveSize(context, fontsize: 14),
      fontWeight: FontWeightHelper.medium,
      color: ColorsManger.black,
    );
  }

  static TextStyle black16w700(BuildContext context) {
    return _getFont(
      context,
      fontSize: responsiveSize(context, fontsize: 16),
      fontWeight: FontWeightHelper.bold,
      color: ColorsManger.black,
    );
  }

  static TextStyle black18w700(BuildContext context) {
    return _getFont(
      context,
      fontSize: responsiveSize(context, fontsize: 18),
      fontWeight: FontWeightHelper.bold,
      color: ColorsManger.black,
    );
  }

  static TextStyle black16w300(BuildContext context) {
    return _getFont(
      context,
      fontSize: responsiveSize(context, fontsize: 16),
      fontWeight: FontWeightHelper.light,
      color: ColorsManger.black,
    );
  }

  static TextStyle black18w300(BuildContext context) {
    return _getFont(
      context,
      fontSize: responsiveSize(context, fontsize: 18),
      fontWeight: FontWeightHelper.light,
      color: ColorsManger.black,
    );
  }

  static TextStyle black20w700(BuildContext context) {
    return _getFont(
      context,
      fontSize: responsiveSize(context, fontsize: 20),
      fontWeight: FontWeightHelper.bold,
      color: ColorsManger.black,
    );
  }

  static TextStyle black24w700(BuildContext context) {
    return _getFont(
      context,
      fontSize: responsiveSize(context, fontsize: 24),
      fontWeight: FontWeightHelper.bold,
      color: ColorsManger.black,
    );
  }

  static TextStyle black24w300(BuildContext context) {
    return _getFont(
      context,
      fontSize: responsiveSize(context, fontsize: 24),
      fontWeight: FontWeightHelper
          .normal, // Intentionally matching original implementation (normal)
      color: ColorsManger.black,
    );
  }

  static TextStyle black30w700(BuildContext context) {
    return _getFont(
      context,
      fontSize: responsiveSize(context, fontsize: 30),
      fontWeight: FontWeightHelper.bold,
      color: ColorsManger.black,
    );
  }

  // Grey
  static TextStyle grey12w400(BuildContext context) {
    return _getFont(
      context,
      fontSize: responsiveSize(context, fontsize: 12),
      fontWeight: FontWeightHelper.normal,
      color: ColorsManger.grey,
    );
  }

  static TextStyle grey14w400(BuildContext context) {
    return _getFont(
      context,
      fontSize: responsiveSize(context, fontsize: 14),
      fontWeight: FontWeightHelper.normal,
      color: ColorsManger.grey,
    );
  }

  static TextStyle grey16w400(BuildContext context) {
    return _getFont(
      context,
      fontSize: responsiveSize(context, fontsize: 16),
      fontWeight: FontWeightHelper.normal,
      color: ColorsManger.grey,
    );
  }

  static TextStyle grey20w400(BuildContext context) {
    return _getFont(
      context,
      fontSize: responsiveSize(context, fontsize: 20),
      fontWeight: FontWeightHelper.normal,
      color: ColorsManger.grey,
    );
  }

  // White
  static TextStyle white16w300(BuildContext context) {
    return _getFont(
      context,
      fontSize: responsiveSize(context, fontsize: 16),
      fontWeight: FontWeightHelper.light,
      color: ColorsManger.white,
    );
  }

  static TextStyle white20w700(BuildContext context) {
    return _getFont(
      context,
      fontSize: responsiveSize(context, fontsize: 20),
      fontWeight: FontWeightHelper.bold,
      color: ColorsManger.white,
    );
  }

  static TextStyle white16w700(BuildContext context) {
    return _getFont(
      context,
      fontSize: responsiveSize(context, fontsize: 16),
      fontWeight: FontWeightHelper.bold,
      color: ColorsManger.white,
    );
  }

  static TextStyle white30w700(BuildContext context) {
    return _getFont(
      context,
      fontSize: responsiveSize(context, fontsize: 30),
      fontWeight: FontWeightHelper.bold,
      color: ColorsManger.white,
    );
  }

  static TextStyle white12w500(BuildContext context) {
    return _getFont(
      context,
      fontSize: responsiveSize(context, fontsize: 12),
      fontWeight: FontWeightHelper.bold, // Matching original implementation
      color: ColorsManger.white,
    );
  }

  // Red
  static TextStyle red16w400(BuildContext context) {
    return _getFont(
      context,
      fontSize: responsiveSize(context, fontsize: 16),
      fontWeight: FontWeightHelper.normal,
      color: ColorsManger.red,
    );
  }

  // Blue
  static TextStyle blue16w400(BuildContext context) {
    return _getFont(
      context,
      fontSize: responsiveSize(context, fontsize: 16),
      fontWeight: FontWeightHelper.normal,
      color: ColorsManger.blue,
    );
  }

  //Icon sizes
  static const double iconXs = 12.0;
  static const double iconSm = 16.0;
  static const double iconMd = 24.0;
  static const double iconLg = 32.0;

  // Button sizes
  static const double buttonHeight = 18.0;
  static const double buttonRadius = 12.0;
  static const double buttonWidth = 120.0;

  //appBar height
  static const double appBarHeight = 56.0;

  // border radius
  static const double borderRadiusSm = 4.0;
  static const double borderRadiusMd = 8.0;
  static const double borderRadiusLg = 12.0;

  // Divider height
  static const double dividerHeight = 1.0;

  // Input field
  static const double inputFieldRadius = 12.0;
  static const double spaceBetweenInputFields = 16.0;

  // Loading indicator size
  static const loadingIndicatorSize = 36.0;
}

double responsiveSize(context, {required double fontsize}) {
  return fontsize * getScalfactor(context);
}

double getScalfactor(context) {
  final double width = MediaQuery.sizeOf(context).width;

  // Using linear interpolation for smoother scaling across breakpoints.
  if (width < 320) {
    // Very small screens
    return lerpDouble(0.7, 0.8, width / 320) ?? 0.8;
  } else if (width < 480) {
    // Mobile phones
    return lerpDouble(0.8, 1.0, (width - 320) / (480 - 320)) ?? 1.0;
  } else if (width < 800) {
    // Tablets in portrait
    return lerpDouble(1.0, 1.1, (width - 480) / (800 - 480)) ?? 1.1;
  } else if (width < 1200) {
    // Tablets in landscape / small desktops
    return lerpDouble(1.1, 1.2, (width - 800) / (1200 - 800)) ?? 1.2;
  } else {
    // Large desktops
    // Slower growth for very large screens to prevent text from becoming too large.
    return 1.2 + (width - 1200) * 0.0003;
  }
}
