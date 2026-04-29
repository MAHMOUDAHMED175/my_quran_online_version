import 'package:my_quran/core/style/colors/colors_manager.dart';
import 'package:my_quran/core/style/fonts/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SettingsSectionHeader extends StatelessWidget {
  final String title;

  const SettingsSectionHeader({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h, left: 8.w, right: 8.w),
      child: Text(
        title,
        style: TextStyles.black12w500(
          context,
        ).copyWith(color: ColorsManger.mainColor, fontWeight: FontWeight.bold),
      ),
    );
  }
}
