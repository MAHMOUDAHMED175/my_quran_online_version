import 'package:my_quran/core/style/colors/colors_manager.dart';
import 'package:my_quran/core/style/fonts/styles.dart';
import 'package:my_quran/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class DhikrCard extends StatelessWidget {
  final Map<String, dynamic> item;
  final int done;
  final int target;
  final Color color;
  final VoidCallback onTap;
  final VoidCallback onCopy;

  const DhikrCard({
    required this.item,
    required this.done,
    required this.target,
    required this.color,
    required this.onTap,
    required this.onCopy,
  });

  @override
  Widget build(BuildContext context) {
    bool isCompleted = done == target;
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: ColorsManger.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: ColorsManger.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
        border: Border.all(
          color: isCompleted
              ? ColorsManger.green.withOpacity(0.3)
              : Colors.transparent,
          width: 2,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                IconButton(
                  onPressed: onCopy,
                  icon: const Icon(
                    Icons.copy_rounded,
                    size: 20,
                    color: ColorsManger.grey,
                  ),
                  tooltip: AppLocalizations.of(context)!.copied_to_clipboard,
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
            child: Text(
              item["zekr"] ?? '',
              textAlign: TextAlign.center,
              style: TextStyles.black20w700(context).copyWith(
                height: 1.8,
                color: ColorsManger.black.withOpacity(0.8),
              ),
            ),
          ),
          if ((item["desc"] ?? '').toString().isNotEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
              child: Text(
                item["desc"] ?? '',
                textAlign: TextAlign.center,
                style: TextStyles.black14w500(context).copyWith(
                  color: ColorsManger.black.withOpacity(0.6),
                  height: 1.5,
                ),
              ),
            ),
          const SizedBox(height: 20),
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onTap,
              borderRadius: const BorderRadius.vertical(
                bottom: Radius.circular(24),
              ),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 20),
                decoration: BoxDecoration(
                  color: isCompleted
                      ? ColorsManger.green.withOpacity(0.1)
                      : color.withOpacity(0.05),
                  borderRadius: const BorderRadius.vertical(
                    bottom: Radius.circular(24),
                  ),
                ),
                child: Column(
                  children: [
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        SizedBox(
                          width: 80,
                          height: 80,
                          child: CircularProgressIndicator(
                            value: done / target,
                            strokeWidth: 6,
                            backgroundColor: ColorsManger.grey.withOpacity(0.1),
                            valueColor: AlwaysStoppedAnimation(
                              isCompleted ? Colors.green : color,
                            ),
                          ),
                        ),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              isCompleted
                                  ? AppLocalizations.of(context)!.done
                                  : (target - done).toString(),
                              style: TextStyles.black20w700(context).copyWith(
                                color: isCompleted ? Colors.green : color,
                              ),
                            ),
                            if (!isCompleted)
                              Text(
                                AppLocalizations.of(context)!.remaining,
                                style: TextStyles.black12w500(context),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
