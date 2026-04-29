import 'package:my_quran/core/style/fonts/styles.dart';
import 'package:my_quran/features/media_content/domain/entities/media_entities.dart';
import 'package:my_quran/features/media_content/data/models/media_models.dart';
import 'package:my_quran/l10n/app_localizations.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:animate_do/animate_do.dart';

class ChannelHeaderWidget extends StatelessWidget {
  final MediaChannel channel;
  final YouTubeChannel selectedChannelInfo;

  const ChannelHeaderWidget({
    super.key,
    required this.channel,
    required this.selectedChannelInfo,
  });

  @override
  Widget build(BuildContext context) {
    return FadeInDown(
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 30.r,
              backgroundImage:
                  selectedChannelInfo.profileImage.isNotEmpty &&
                      selectedChannelInfo.profileImage != '...'
                  ? CachedNetworkImageProvider(selectedChannelInfo.profileImage)
                  : null,
              child:
                  selectedChannelInfo.profileImage.isEmpty ||
                      selectedChannelInfo.profileImage == '...'
                  ? const Icon(Icons.person, size: 40)
                  : null,
            ),
            SizedBox(width: 16.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    selectedChannelInfo.name,
                    style: TextStyles.black18w700(context),
                  ),
                  SizedBox(height: 4.h),
                  Row(
                    children: [
                      Icon(Icons.people, size: 16.sp, color: Colors.grey),
                      SizedBox(width: 4.w),
                      Text(
                        channel.subscriberCount,
                        style: TextStyles.grey14w400(context),
                      ),
                      SizedBox(width: 16.w),
                      Icon(
                        Icons.video_collection,
                        size: 16.sp,
                        color: Colors.grey,
                      ),
                      SizedBox(width: 4.w),
                      Text(
                        channel.videoCount,
                        style: TextStyles.grey14w400(context),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
