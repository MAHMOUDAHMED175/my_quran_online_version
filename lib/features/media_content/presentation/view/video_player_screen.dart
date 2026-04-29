import 'package:my_quran/core/style/colors/colors_manager.dart';
import 'package:my_quran/core/style/fonts/styles.dart';
import 'package:my_quran/features/media_content/domain/entities/media_entities.dart';
import 'package:my_quran/features/media_content/presentation/logic/media_cubit.dart';
import 'package:my_quran/features/media_content/presentation/logic/media_state.dart';
import 'package:my_quran/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import 'package:animate_do/animate_do.dart';

class VideoPlayerScreen extends StatefulWidget {
  final List<MediaVideo> videos;
  final int initialIndex;
  final String? channelId;
  final String? playlistId;

  const VideoPlayerScreen({
    super.key,
    required this.videos,
    required this.initialIndex,
    this.channelId,
    this.playlistId,
  });

  @override
  State<VideoPlayerScreen> createState() => _VideoPlayerScreenState();
}

class _VideoPlayerScreenState extends State<VideoPlayerScreen> {
  late YoutubePlayerController _controller;
  bool _isFullScreen = false;
  late ScrollController _scrollController;
  bool _isPlayerReady = false;
  bool _isLoadingMoreLocal = false;
  bool _renderPlayer = false;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController()..addListener(_onScroll);
    _initController(widget.videos[widget.initialIndex].id);
    // قفل الاتجاه على Portrait
    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

    // Defer player rendering to prevent freezing during navigation transition
    Future.delayed(const Duration(milliseconds: 300), () {
      if (mounted) {
        setState(() {
          _renderPlayer = true;
        });
      }
    });
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200.h) {
      final cubit = context.read<MediaCubit>();
      final state = cubit.state;

      if (state is MediaSuccessState &&
          !_isLoadingMoreLocal &&
          !state.isPaginationLoading &&
          state.nextPageToken != null) {
        _isLoadingMoreLocal = true;

        Future future;

        if (widget.playlistId != null) {
          future = cubit.loadMorePlaylistVideos(widget.playlistId!);
        } else {
          future = cubit.loadMoreVideos();
        }

        future.whenComplete(() {
          _isLoadingMoreLocal = false;
        });
      }
    }
  }

  void _initController(String videoId) {
    _controller = YoutubePlayerController(
      initialVideoId: videoId,
      flags: const YoutubePlayerFlags(
        autoPlay: true,
        mute: false,
        enableCaption: false,
      ),
    )..addListener(_onPlayerStateChange);
  }

  void _onPlayerStateChange() {
    if (!mounted) return;

    final isFull = _controller.value.isFullScreen;
    if (isFull != _isFullScreen) {
      setState(() {
        _isFullScreen = isFull;
      });
    }

    if (_controller.value.playerState == PlayerState.ended) {
      _playNext();
    }
  }

  void _playNext() {
    final state = context.read<MediaCubit>().state;

    if (state is! MediaSuccessState) return;

    final nextIndex = state.selectedVideoIndex + 1;

    if (nextIndex >= state.videos.length) {
      if (state.nextPageToken != null) {
        if (widget.playlistId != null) {
          context.read<MediaCubit>().loadMorePlaylistVideos(widget.playlistId!);
        } else {
          context.read<MediaCubit>().loadMoreVideos();
        }
      }
      return;
    }

    context.read<MediaCubit>().selectVideo(nextIndex);

    if (_isPlayerReady) {
      _controller.load(state.videos[nextIndex].id);
    }
  }

  void _playPrevious() {
    final state = context.read<MediaCubit>().state;
    if (state is MediaSuccessState) {
      if (state.selectedVideoIndex > 0) {
        final prevIndex = state.selectedVideoIndex - 1;
        context.read<MediaCubit>().selectVideo(prevIndex);
        if (_isPlayerReady) {
          _controller.load(state.videos[prevIndex].id);
        }
      }
    }
  }

  @override
  void deactivate() {
    _controller.pause();
    super.deactivate();
  }

  @override
  void dispose() {
    SystemChrome.setPreferredOrientations(DeviceOrientation.values);
    _scrollController.dispose();
    _controller.removeListener(_onPlayerStateChange);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManger.whiteGreen,
      appBar: _isFullScreen
          ? null
          : AppBar(
              backgroundColor: ColorsManger.mainColor,
              elevation: 0,
              title: Text(
                AppLocalizations.of(context)!.islamic_content,
                style: TextStyles.white16w700(
                  context,
                ).copyWith(fontFamily: 'Cairo'),
              ),
              leading: IconButton(
                icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
                onPressed: () => Navigator.pop(context),
              ),
            ),
      body: Column(
        children: [
          SizedBox(
            height: _isFullScreen
                ? MediaQuery.of(context).size.height
                : MediaQuery.of(context).size.width / (16 / 9),
            width: MediaQuery.of(context).size.width,
            child: _renderPlayer 
                ? YoutubePlayer(
                    controller: _controller,
                    showVideoProgressIndicator: true,
                    progressIndicatorColor: ColorsManger.mainColor,
                    onReady: () {
                      _isPlayerReady = true;
                    },
                    progressColors: const ProgressBarColors(
                      playedColor: ColorsManger.mainColor,
                      handleColor: ColorsManger.mainColor,
                    ),
                  )
                : const Center(
                    child: CircularProgressIndicator(
                      color: ColorsManger.mainColor,
                    ),
                  ),
          ),
          if (!_isFullScreen)
            Expanded(
              child: BlocBuilder<MediaCubit, MediaState>(
                builder: (context, state) {
                  if (state is! MediaSuccessState) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  final video = state.videos[state.selectedVideoIndex];

                  return Column(
                    children: [
                      _buildControls(context, state),
                      Expanded(
                        child: CustomScrollView(
                          controller: _scrollController,
                          slivers: [
                            _buildVideoInfo(video),
                            _buildMoreVideosHeader(),
                            _buildVideosSliverList(state),
                            if (state.isPaginationLoading)
                              const SliverToBoxAdapter(
                                child: Center(
                                  child: Padding(
                                    padding: EdgeInsets.all(16.0),
                                    child: CircularProgressIndicator(
                                      color: ColorsManger.mainColor,
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildControls(BuildContext context, MediaSuccessState state) {
    final hasNext =
        state.selectedVideoIndex < state.videos.length - 1 ||
        state.nextPageToken != null;
    final hasPrev = state.selectedVideoIndex > 0;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildNavButton(
            icon: Icons.skip_next,
            label: AppLocalizations.of(context)!.previous,
            onTap: hasPrev ? _playPrevious : null,
            isNext: false,
          ),
          _buildNavButton(
            icon: Icons.skip_previous,
            label: AppLocalizations.of(context)!.next,
            onTap: hasNext ? _playNext : null,
            isNext: true,
          ),
        ],
      ),
    );
  }

  Widget _buildVideoInfo(MediaVideo video) {
    return SliverToBoxAdapter(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.all(16.w),
            child: Text(
              video.title,
              style: TextStyles.black16w700(
                context,
              ).copyWith(fontFamily: 'Cairo'),
              textAlign: TextAlign.right,
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Text(
              video.publishedAt,
              style: TextStyles.grey14w400(context),
            ),
          ),
          SizedBox(height: 16.h),
          const Divider(),
        ],
      ),
    );
  }

  Widget _buildMoreVideosHeader() {
    return SliverToBoxAdapter(
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Text(
          AppLocalizations.of(context)!.more_videos,
          style: TextStyles.black16w700(context).copyWith(fontFamily: 'Cairo'),
        ),
      ),
    );
  }

  Widget _buildVideosSliverList(MediaSuccessState state) {
    return SliverList(
      delegate: SliverChildBuilderDelegate((context, index) {
        final v = state.videos[index];
        final isNowPlaying = index == state.selectedVideoIndex;
        return ListTile(
          tileColor: isNowPlaying
              ? ColorsManger.mainColor.withValues(alpha: 0.1)
              : null,
          leading: ClipRRect(
            borderRadius: BorderRadius.circular(8.r),
            child: Image.network(
              v.thumbnailUrl,
              width: 80.w,
              height: 45.h,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                width: 80.w,
                height: 45.h,
                color: Colors.grey,
                child: const Icon(Icons.error, size: 20),
              ),
            ),
          ),
          title: Text(
            v.title,
            style: TextStyles.black14w500(context).copyWith(
              fontFamily: 'Cairo',
              color: isNowPlaying ? ColorsManger.mainColor : Colors.black87,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          onTap: () => _onVideoTap(index, v.id, isNowPlaying),
        );
      }, childCount: state.videos.length),
    );
  }

  void _onVideoTap(int index, String videoId, bool isNowPlaying) {
    if (!isNowPlaying) {
      context.read<MediaCubit>().selectVideo(index);
      if (_isPlayerReady) {
        _controller.load(videoId);
      }
    }
  }

  Widget _buildNavButton({
    required IconData icon,
    required String label,
    required VoidCallback? onTap,
    required bool isNext,
  }) {
    return FadeIn(
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
          decoration: BoxDecoration(
            color: onTap == null ? Colors.grey[300] : ColorsManger.mainColor,
            borderRadius: BorderRadius.circular(20.r),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (!isNext) Icon(icon, color: Colors.white, size: 20.w),
              SizedBox(width: 8.w),
              Text(
                label,
                style: TextStyle(
                  color: Colors.white,
                  fontFamily: 'Cairo',
                  fontSize: 14.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              if (isNext) SizedBox(width: 8.w),
              if (isNext) Icon(icon, color: Colors.white, size: 20.w),
            ],
          ),
        ),
      ),
    );
  }
}
