import 'package:my_quran/core/style/colors/colors_manager.dart';
import 'package:my_quran/l10n/app_localizations.dart';
import 'package:my_quran/features/hadith/data/model/hadiths.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:share_plus/share_plus.dart';

class HadithsContainer extends StatelessWidget {
  final Hadiths hadiths;
  final int index;
  const HadithsContainer({
    super.key,
    required this.hadiths,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24, left: 14, right: 14, top: 10),
      child: Container(
        // height: 180,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade300,
              spreadRadius: 6,
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
          color: ColorsManger.white,
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Row(
                children: [
                  Text(
                    AppLocalizations.of(context)!.hadith_number_label((index + 1).toString()),
                    style: GoogleFonts.amiri(
                      color: const Color(0xFFA85000),
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.copy),
                    onPressed: () {
                      SharePlus.instance.share(
                        ShareParams(text: hadiths.content),
                      );
                    },
                  ),
                ],
              ),
              Divider(color: Colors.grey.shade300, thickness: 1),
              const SizedBox(height: 16),
              Text(
                hadiths.content,
                style: GoogleFonts.elMessiri(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
