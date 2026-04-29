import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:share_plus/share_plus.dart';

class AsmaAllahCard extends StatelessWidget {
  final String name;
  final String description;

  const AsmaAllahCard({
    super.key,
    required this.name,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(24.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(height: 60.h),

          /// Name
          Text(
            name,
            textAlign: TextAlign.center,
            style: GoogleFonts.amiri(
              fontSize: 56.sp,
              color: Colors.white,
              fontWeight: FontWeight.bold,
              shadows: [
                Shadow(
                  blurRadius: 40,
                  color: Colors.tealAccent.withOpacity(.7),
                ),
              ],
            ),
          ).animate().fade().scale(),

          SizedBox(height: 30.h),

          /// Description
          IconButton(
            onPressed: () {
              SharePlus.instance.share(
                ShareParams(text: "$name\n$description"),
              );
            },
            icon: const Icon(Icons.share, color: Colors.white),
          ),
          Container(
            padding: EdgeInsets.all(22.w),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(.08),
              borderRadius: BorderRadius.circular(28.r),
              border: Border.all(color: Colors.white.withOpacity(.15)),
            ),
            child: InkWell(
              onTap: () {
                SharePlus.instance.share(
                  ShareParams(text: "$name\n$description"),
                );
              },
              child: Text(
                description,
                textAlign: TextAlign.center,
                style: GoogleFonts.cairo(
                  fontSize: 18.sp,
                  color: Colors.white70,
                  height: 1.8,
                ),
              ),
            ),
          ).animate().fade(delay: 300.ms).slideY(begin: .3),

          SizedBox(height: 120.h),
        ],
      ),
    );
  }
}
