import 'dart:async';

import 'package:my_quran/core/style/colors/colors_manager.dart';
import 'package:my_quran/core/style/fonts/styles.dart';
import 'package:my_quran/features/azkar/presentation/widgets/dhikr_card_widget.dart';
import 'package:my_quran/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';

class AzkarDetailsScreen extends StatefulWidget {
  final String category;
  final List<Map<String, dynamic>> azkarList;
  final Color color;

  const AzkarDetailsScreen({
    super.key,
    required this.category,
    required this.azkarList,
    required this.color,
  });

  @override
  State<AzkarDetailsScreen> createState() => _AzkarDetailsScreenState();
}

class _AzkarDetailsScreenState extends State<AzkarDetailsScreen> {
  final Map<int, int> counters = {};
  Timer? _autoPlay;

  @override
  void initState() {
    super.initState();
    for (int i = 0; i < widget.azkarList.length; i++) {
      counters[i] = 0;
    }
  }

  @override
  void dispose() {
    _autoPlay?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManger.white,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 120.0,
            floating: false,
            pinned: true,
            backgroundColor: widget.color,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                widget.category,
                style: TextStyles.white16w700(context),
              ),
              centerTitle: true,
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [widget.color, widget.color.withOpacity(0.7)],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate((context, i) {
                final item = widget.azkarList[i];
                final done = counters[i] ?? 0;
                final target = (item["repeat"] is int && item["repeat"] > 0)
                    ? item["repeat"] as int
                    : 1;

                return DhikrCard(
                  item: item,
                  done: done,
                  target: target,
                  color: widget.color,
                  onTap: () {
                    if (done < target) {
                      setState(() {
                        counters[i] = done + 1;
                      });
                      if (done + 1 == target) {
                        HapticFeedback.heavyImpact();
                      } else {
                        HapticFeedback.lightImpact();
                      }
                    }
                  },
                  onCopy: () {
                    Clipboard.setData(ClipboardData(text: item["zekr"] ?? ''));
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          AppLocalizations.of(context)!.copied_to_clipboard,
                          textAlign: TextAlign.center,
                        ),
                        behavior: SnackBarBehavior.floating,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        duration: const Duration(seconds: 1),
                      ),
                    );
                  },
                ).animate().fadeIn(duration: 300.ms).slideY(begin: 0.1, end: 0);
              }, childCount: widget.azkarList.length),
            ),
          ),
        ],
      ),
    );
  }
}
