import 'package:my_quran/core/style/colors/colors_manager.dart';
import 'package:my_quran/core/style/fonts/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PrayerTimeItem extends StatelessWidget {
  final String name;
  final String time;
  final IconData icon;
  final bool isNext;

  const PrayerTimeItem({
    super.key,
    required this.name,
    required this.time,
    required this.icon,
    this.isNext = false,
  });

  String _formatTime(String time24) {
    final parts = time24.split(':');
    final hour = int.parse(parts[0]);
    final minute = parts[1];
    final period = hour >= 12 ? 'PM' : 'AM';
    final hour12 = hour == 0 ? 12 : (hour > 12 ? hour - 12 : hour);
    return '$hour12:$minute $period';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
      decoration: BoxDecoration(
        color: isNext ? ColorsManger.mainColor.withOpacity(0.1) : Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        border: isNext
            ? Border.all(color: ColorsManger.mainColor, width: 1.5)
            : null,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(
                icon,
                color: isNext ? ColorsManger.mainColor : ColorsManger.grey,
                size: 24.sp,
              ),
              SizedBox(width: 16.w),
              Text(
                name,
                style: TextStyles.black16w700(context).copyWith(
                  color: isNext ? ColorsManger.mainColor : Colors.black,
                  fontFamily: 'Cairo',
                ),
              ),
            ],
          ),
          Text(
            _formatTime(time),
            style: TextStyles.black16w700(
              context,
            ).copyWith(color: isNext ? ColorsManger.mainColor : Colors.black),
          ),
        ],
      ),
    );
  }
}
