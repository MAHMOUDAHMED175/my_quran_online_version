import 'package:my_quran/core/style/colors/colors_manager.dart';
import 'package:my_quran/core/style/fonts/styles.dart';
import 'package:my_quran/features/media_content/domain/entities/media_entities.dart';
import 'package:my_quran/features/media_content/presentation/widgets/video_item_widget.dart';
import 'package:my_quran/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class VideoListWidget extends StatelessWidget {
  final List<MediaVideo> videos;
  final ScrollController scrollController;
  final bool isPaginationLoading;
  final Function(int) onVideoTap;
  final Future<void> Function() onRefresh;

  const VideoListWidget({
    super.key,
    required this.videos,
    required this.scrollController,
    required this.isPaginationLoading,
    required this.onVideoTap,
    required this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    if (videos.isEmpty) {
      return Center(
        child: Text(
          AppLocalizations.of(context)!.no_videos,
          style: TextStyles.grey14w400(context),
        ),
      );
    }
    return RefreshIndicator(
      onRefresh: onRefresh,
      child: ListView.separated(
        controller: scrollController,
        padding: EdgeInsets.all(16.w),
        itemCount: videos.length + (isPaginationLoading ? 1 : 0),
        separatorBuilder: (context, index) => SizedBox(height: 16.h),
        itemBuilder: (context, index) {
          if (index == videos.length) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: CircularProgressIndicator(color: ColorsManger.mainColor),
              ),
            );
          }
          return VideoItemWidget(
            video: videos[index],
            onTap: () => onVideoTap(index),
          );
        },
      ),
    );
  }
}
