import 'dart:async';

import 'package:my_quran/features/prayer_times/data/static/asma_allah_data.dart';
import 'package:my_quran/features/prayer_times/presentation/widgets/asma_allah_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class AsmaAllahScreen extends StatefulWidget {
  const AsmaAllahScreen({super.key});

  @override
  State<AsmaAllahScreen> createState() => _AsmaAllahScreenState();
}

class _AsmaAllahScreenState extends State<AsmaAllahScreen> {
  final PageController controller = PageController();

  Timer? autoPlay;
  int index = 0;
  late List<Map<String, String>> names;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    names = AsmaAllahData.getLocalizedNames(context);
  }

  @override
  void initState() {
    super.initState();
    // names is initialized in didChangeDependencies
    autoPlay = Timer.periodic(const Duration(seconds: 10), (_) {
      if (index < names.length - 1) {
        controller.nextPage(duration: 600.ms, curve: Curves.easeInOut);
      } else {
        controller.jumpToPage(0);
      }
    });
  }

  @override
  void dispose() {
    autoPlay?.cancel();
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          /// Background
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF0B1E26), Color(0xFF1E3C48)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),

          SafeArea(
            child: Column(
              children: [
                /// Tabs (All names visible)
                SizedBox(
                  height: 70.h,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: names.length,
                    itemBuilder: (_, i) {
                      final selected = i == index;

                      return GestureDetector(
                        onTap: () {
                          controller.animateToPage(
                            i,
                            duration: 500.ms,
                            curve: Curves.easeInOut,
                          );
                        },
                        child: AnimatedContainer(
                          duration: 300.ms,
                          margin: EdgeInsets.symmetric(
                            horizontal: 8.w,
                            vertical: 12.h,
                          ),
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          decoration: BoxDecoration(
                            color: selected
                                ? Colors.tealAccent
                                : Colors.white.withOpacity(.1),
                            borderRadius: BorderRadius.circular(20.r),
                          ),
                          child: Center(
                            child: Text(
                              names[i]["name"]!,
                              style: GoogleFonts.cairo(
                                color: selected ? Colors.black : Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 14.sp,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),

                /// Page content
                Expanded(
                  child: PageView.builder(
                    controller: controller,
                    itemCount: names.length,
                    onPageChanged: (i) {
                      setState(() => index = i);
                    },
                    itemBuilder: (_, i) {
                      final item = names[i];
                      return AsmaAllahCard(
                        name: item["name"]!,
                        description: item["desc"]!,
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
