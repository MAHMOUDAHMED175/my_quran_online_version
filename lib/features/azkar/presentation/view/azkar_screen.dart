import 'package:my_quran/core/app/app_cubit/cubit/app_cubit_cubit.dart';
import 'package:my_quran/core/routes/app_routes.dart';
import 'package:my_quran/core/style/fonts/styles.dart';
import 'package:my_quran/features/azkar/data/model_askar.dart';
import 'package:my_quran/features/azkar/data/model_askar_en.dart'
    hide categories;
import 'package:my_quran/features/azkar/presentation/widgets/category_grid_item_widget.dart';
import 'package:my_quran/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AzkarScreen extends StatelessWidget {
  const AzkarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppCubit, AppCubitState>(
      builder: (context, state) {
        return Scaffold(
          body: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF0D324D), Color(0xFF7F9CA8)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: SafeArea(
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  Text(
                    AppLocalizations.of(context)!.azkar,
                    style: TextStyles.white20w700(context),
                  ),
                  const SizedBox(height: 20),
                  Expanded(
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final crossAxisCount = constraints.maxWidth > 600
                            ? 3
                            : 2;
                        return GridView.builder(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 10,
                          ),
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: crossAxisCount,
                                crossAxisSpacing: 16,
                                mainAxisSpacing: 16,
                                childAspectRatio: 0.85,
                              ),
                          itemCount: categories.length,
                          itemBuilder: (_, i) {
                            final item = categories[i];
                            final l10nKey = item["l10nKey"] as String?;
                            final localizedTitle = _getLocalizedTitle(
                              context,
                              l10nKey,
                              item["title"] as String,
                            );

                            return CategoryGridItem(
                              item: item,
                              title: localizedTitle,
                              onTap: () {
                                final isEnglish =
                                    Localizations.localeOf(
                                      context,
                                    ).languageCode ==
                                    'en';
                                final key = l10nKey ?? "";
                                final data = isEnglish
                                    ? (azkarMapEn[key] ?? azkarMap[key] ?? [])
                                    : (azkarMap[key] ?? []);

                                Navigator.pushNamed(
                                  context,
                                  AppRoutes.azkarDetailsScreen,
                                  arguments: {
                                    "category": localizedTitle,
                                    "azkarList": data,
                                    "color": item["color"] as Color,
                                  },
                                );
                              },
                            );
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  String _getLocalizedTitle(
    BuildContext context,
    String? key,
    String defaultTitle,
  ) {
    if (key == null) return defaultTitle;
    final l10n = AppLocalizations.of(context)!;
    final Map<String, String> mapping = {
      'morning_azkar': l10n.morning_azkar,
      'evening_azkar': l10n.evening_azkar,
      'sleeping_azkar': l10n.sleeping_azkar,
      'after_prayer_azkar': l10n.after_prayer_azkar,
      'wake_up_azkar': l10n.wake_up_azkar,
      'wudu_azkar': l10n.wudu_azkar,
      'prophets_duas': l10n.prophets_duas,
      'ruqyah_sharia': l10n.ruqyah_sharia,
      'various_duas': l10n.various_duas,
      'evil_eye_azkar': l10n.evil_eye_azkar,
      'adhan_duas': l10n.adhan_duas,
      'sleep_ruqyah': l10n.sleep_ruqyah,
      'mosque_azkar': l10n.mosque_azkar,
      'funeral_duas': l10n.funeral_duas,
      'children_ruqyah': l10n.children_ruqyah,
      'home_azkar': l10n.home_azkar,
      'food_drink_azkar': l10n.food_drink_azkar,
      'comprehensive_duas': l10n.comprehensive_duas,
      'toilet_azkar': l10n.toilet_azkar,
      'hajj_umrah_duas': l10n.hajj_umrah_duas,
      'quran_virtues': l10n.quran_virtues,
      'meaning_of_dua': l10n.meaning_of_dua,
      'dhikr_virtues': l10n.dhikr_virtues,
      'dhikr_and_surah_virtues': l10n.dhikr_and_surah_virtues,
      'rabbana_duas': l10n.rabbana_duas,
      'general_duas': l10n.general_duas,
    };

    return mapping[key.trim()] ?? defaultTitle;
  }
}
