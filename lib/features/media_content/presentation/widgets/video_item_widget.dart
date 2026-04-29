import 'package:my_quran/core/di/injection_container.dart';
import 'package:my_quran/l10n/app_localizations.dart';
import 'package:my_quran/core/style/colors/colors_manager.dart';
import 'package:my_quran/core/style/fonts/styles.dart';
import 'package:my_quran/features/media_content/data/service/video_download_service.dart';
import 'package:my_quran/features/media_content/domain/entities/media_entities.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:animate_do/animate_do.dart';
import 'package:share_plus/share_plus.dart';

class VideoItemWidget extends StatefulWidget {
  final MediaVideo video;
  final VoidCallback onTap;

  const VideoItemWidget({super.key, required this.video, required this.onTap});

  @override
  State<VideoItemWidget> createState() => _VideoItemWidgetState();
}

class _VideoItemWidgetState extends State<VideoItemWidget> {
  double? _downloadProgress;
  bool _isDownloading = false;

  Future<void> _shareAsFile() async {
    setState(() {
      _isDownloading = true;
      _downloadProgress = 0.0;
    });

    await sl<VideoDownloadService>().shareVideoFile(
      widget.video.id,
      widget.video.title,
      (progress) {
        if (mounted) {
          setState(() {
            _downloadProgress = progress;
          });
        }
      },
    );

    if (mounted) {
      setState(() {
        _isDownloading = false;
        _downloadProgress = null;
      });
    }
  }

  Future<void> _downloadToDevice() async {
    setState(() {
      _isDownloading = true;
      _downloadProgress = 0.0;
    });

    try {
      final path = await sl<VideoDownloadService>().downloadVideo(
        widget.video.id,
        widget.video.title,
        isTemporary: false,
        onProgress: (progress) {
          if (mounted) {
            setState(() {
              _downloadProgress = progress;
            });
          }
        },
      );

      if (mounted) {
        setState(() {
          _isDownloading = false;
          _downloadProgress = null;
        });

        if (path != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(AppLocalizations.of(context)!.video_download_success)),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(AppLocalizations.of(context)!.video_download_error)),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isDownloading = false;
          _downloadProgress = null;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: ${e.toString()}')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return FadeInUp(
      child: InkWell(
        onTap: widget.onTap,
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15.r),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(15.r),
                    ),
                    child: CachedNetworkImage(
                      imageUrl: widget.video.thumbnailUrl,
                      height: 180.h,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      placeholder: (context, url) =>
                          Container(color: Colors.grey[200]),
                      errorWidget: (context, url, error) =>
                          const Icon(Icons.error),
                    ),
                  ),
                  if (_isDownloading)
                    Container(
                      height: 180.h,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.5),
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(15.r),
                        ),
                      ),
                      child: Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            CircularProgressIndicator(
                              value: _downloadProgress,
                              color: Colors.white,
                            ),
                            SizedBox(height: 10.h),
                            Text(
                              '${((_downloadProgress ?? 0) * 100).toInt()}%',
                              style: const TextStyle(color: Colors.white),
                            ),
                          ],
                        ),
                      ),
                    )
                  else
                    Icon(
                      Icons.play_circle_fill,
                      color: Colors.white.withValues(alpha: 0.8),
                      size: 50.sp,
                    ),
                  Positioned(
                    bottom: 8.h,
                    right: 8.w,
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 8.w,
                        vertical: 4.h,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.8),
                        borderRadius: BorderRadius.circular(4.r),
                      ),
                      child: Text(
                        widget.video.duration,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: EdgeInsets.all(12.w),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.video.title,
                            style: TextStyles.black14w500(context),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          SizedBox(height: 4.h),
                          Text(
                            _formatPublishedAt(context, widget.video.publishedAt),
                            style: TextStyles.grey12w400(context),
                          ),
                        ],
                      ),
                    ),
                    _buildActionButtons(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionButtons() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          icon: const Icon(
            Icons.download_rounded,
            color: ColorsManger.mainColor,
            size: 22,
          ),
          onPressed: _isDownloading ? null : _downloadToDevice,
        ),
        PopupMenuButton<String>(
          icon: const Icon(
            Icons.share_rounded,
            color: ColorsManger.mainColor,
            size: 22,
          ),
          onSelected: (value) {
            if (value == 'link') {
              Share.share(
                'https://www.youtube.com/watch?v=${widget.video.id}',
              );
            } else if (value == 'file') {
              _shareAsFile();
            }
          },
          itemBuilder: (context) => [
            PopupMenuItem(
              value: 'link',
              child: Row(
                children: [
                  Icon(Icons.link, size: 20),
                  SizedBox(width: 8),
                  Text(AppLocalizations.of(context)!.share_link),
                ],
              ),
            ),
            PopupMenuItem(
              value: 'file',
              child: Row(
                children: [
                  Icon(Icons.video_collection_rounded, size: 20),
                  SizedBox(width: 8),
                  Text(AppLocalizations.of(context)!.share_video),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  String _formatPublishedAt(BuildContext context, String publishedAt) {
    if (publishedAt == 'today_label') {
      return AppLocalizations.of(context)!.today_label;
    }
    if (publishedAt.contains(':')) {
      final parts = publishedAt.split(':');
      final key = parts[0];
      final value = parts[1];
      if (key == 'years_ago') {
        return AppLocalizations.of(context)!.years_ago(value);
      } else if (key == 'months_ago') {
        return AppLocalizations.of(context)!.months_ago(value);
      } else if (key == 'days_ago') {
        return AppLocalizations.of(context)!.days_ago(value);
      }
    }
    return publishedAt;
  }
}
