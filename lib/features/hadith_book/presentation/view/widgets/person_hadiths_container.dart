import 'package:my_quran/core/style/colors/colors_manager.dart';
import 'package:my_quran/core/style/fonts/styles.dart';
import 'package:my_quran/core/style/colors/colors_manager.dart';
import 'package:my_quran/core/style/fonts/styles.dart';
import 'package:my_quran/features/hadith/presentation/view/screen/hadiths_screen.dart';
import 'package:my_quran/features/hadith_book/data/model/books_hadiths.dart';
import 'package:my_quran/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PersonHadithsContainer extends StatelessWidget {
  final BooksHadiths hadiths;
  final int index;

  const PersonHadithsContainer({
    super.key,
    required this.hadiths,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24, left: 8, right: 8, top: 8),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) =>
                  HadithsScreen(title: hadiths.name, id: hadiths.id),
            ),
          );
        },
        child: Container(
          height: 120.h,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                color: ColorsManger.gray.withValues(alpha: 0.3),
                spreadRadius: 6,
                blurRadius: 6,
                offset: const Offset(0, 3),
              ),
            ],
            color: ColorsManger.white,
          ),
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                CircleAvatar(
                  radius: 15.r,
                  backgroundColor: const Color(0xFFA85000),
                  child: Text(
                    '${index + 1}',
                    style: TextStyles.white16w700(context),
                  ),
                ),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(hadiths.name, style: TextStyles.black16w700(context)),
                    const SizedBox(height: 8),
                    Text(hadiths.id, style: TextStyles.grey14w400(context)),
                  ],
                ),
                const SizedBox(width: 24),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      AppLocalizations.of(context)!.number_of_hadiths,
                      style: TextStyles.grey14w400(context),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${hadiths.numberOfHadiths}',
                      style: TextStyles.black16w700(
                        context,
                      ).copyWith(color: const Color(0xFFA85000)),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
