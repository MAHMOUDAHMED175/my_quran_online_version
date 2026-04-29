import 'package:my_quran/core/app/app_cubit/cubit/app_cubit_cubit.dart';
import 'package:my_quran/core/style/colors/colors_manager.dart';
import 'package:my_quran/core/style/fonts/styles.dart';
import 'package:my_quran/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TajweedRulesScreen extends StatelessWidget {
  const TajweedRulesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: ColorsManger.whiteGreen,
      appBar: AppBar(
        backgroundColor: ColorsManger.mainColor,
        title: Text(l10n.tajweed_guide, style: TextStyles.white20w700(context)),
        centerTitle: true,
      ),
      body: ListView(
        padding: EdgeInsets.all(16.w),
        children: [
          _buildInfoCard(context, l10n.tajweed_guide_intro),
          SizedBox(height: 16.h),
          _buildRuleSection(
            context,
            title: l10n.tajweed_madd_title,
            description: l10n.tajweed_madd_desc,
            examples: [
              'المد الطبيعي: قَ<span>ا</span>لَ، يَقُ<span>و</span>لُ',
              'المد الجائز: فِ<span class="madda_permissible">يٓ</span> أَيَّامٍ، قَالُ<span class="madda_permissible">وٓ</span>া۟ أَنُؤْمِنُ',
              'المد الواجب: جَ<span class="madda_obligatory">آ</span>ءَ، سُ<span class="madda_obligatory">وٓ</span>ءُ',
            ],
          ),
          _buildRuleSection(
            context,
            title: l10n.tajweed_ghunnah_title,
            description: l10n.tajweed_ghunnah_desc,
            examples: [
              l10n.tajweed_ghunnah_example_1,
              l10n.tajweed_ghunnah_example_2,
            ],
          ),
          _buildRuleSection(
            context,
            title: l10n.tajweed_ikhfa_title,
            description: l10n.tajweed_ikhfa_desc,
            examples: [
              l10n.tajweed_ikhfa_example_1,
              l10n.tajweed_ikhfa_example_2,
            ],
          ),
          _buildRuleSection(
            context,
            title: l10n.tajweed_qalaqah_title,
            description: l10n.tajweed_qalaqah_desc,
            examples: [
              l10n.tajweed_qalaqah_example_1,
            ],
          ),
          _buildRuleSection(
            context,
            title: l10n.tajweed_iqlab_title,
            description: l10n.tajweed_iqlab_desc,
            examples: [
              l10n.tajweed_iqlab_example_1,
            ],
          ),
          _buildRuleSection(
            context,
            title: l10n.tajweed_other_title,
            description: l10n.tajweed_other_desc,
            examples: [
              l10n.tajweed_other_example_1,
              l10n.tajweed_other_example_2,
              l10n.tajweed_other_example_3,
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard(BuildContext context, String introText) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: ColorsManger.mainColor,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(Icons.info_outline, color: Colors.white, size: 32.sp),
          SizedBox(width: 16.w),
          Expanded(
            child: Text(
              introText,
              style: TextStyles.white16w300(context),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRuleSection(
    BuildContext context, {
    required String title,
    required String description,
    required List<String> examples,
  }) {
    final l10n = AppLocalizations.of(context)!;
    return Card(
      elevation: 2,
      margin: EdgeInsets.only(bottom: 16.h),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyles.black16w700(context)
                  .copyWith(color: Colors.black, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8.h),
            Text(
              description,
              style: TextStyles.grey14w400(
                context,
              ).copyWith(height: 1.5),
            ),
            SizedBox(height: 12.h),
            Divider(color: Colors.grey[300]),
            SizedBox(height: 8.h),
            Text(
              l10n.tajweed_examples,
              style: TextStyles.black14w500(
                context,
              ).copyWith(fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8.h),
            ...examples.map(
              (example) => Padding(
                padding: EdgeInsets.only(bottom: 4.h),
                child: BlocBuilder<AppCubit, AppCubitState>(
                  builder: (context, state) {
                    final currentFont = context
                        .read<AppCubit>()
                        .currentFontFamily;
                    return Html(
                      data: example,
                      style: {
                        "body": Style(
                          fontFamily: currentFont,
                          fontSize: FontSize(20.sp),
                          color: Colors.black,
                          margin: Margins.zero,
                          padding: HtmlPaddings.zero,
                        ),
                        ".ghunnah": Style(
                          color: Colors.green,
                        ),
                        ".idgham_ghunnah": Style(
                          color: Colors.green,
                        ),
                        ".idgham_mutajanisayn": Style(
                          color: Colors.green,
                        ),
                        ".idgham_mutaqaribayn": Style(
                          color: Colors.green,
                        ),
                        ".idgham_shafawi": Style(
                          color: Colors.green,
                        ),
                        ".idgham_wo_ghunnah": Style(
                          color: Colors.grey,
                        ),
                        ".madda_normal": Style(
                          color: Colors.red,
                        ),
                        ".madda_permissible": Style(
                          color: const Color(0xFFE91E63),
                        ),
                        ".madda_obligatory": Style(
                          color: Colors.red,
                        ),
                        ".madda_necessary": Style(
                          color: const Color(0xFF880E4F),
                        ),
                        ".ikhafa": Style(
                          color: Colors.blue,
                        ),
                        ".ikhafa_shafawi": Style(
                          color: Colors.blue,
                        ),
                        ".qalaqah": Style(
                          color: Colors.orange[900],
                        ),
                        ".iqlab": Style(
                          color: Colors.pink,
                        ),
                        ".ham_wasl": Style(
                          color: Colors.grey,
                        ),
                        ".laam_shamsiyah": Style(
                          color: Colors.grey,
                        ),
                      },
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
