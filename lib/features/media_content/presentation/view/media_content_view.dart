import 'package:my_quran/core/style/colors/colors_manager.dart';
import 'package:my_quran/core/style/fonts/styles.dart';
import 'package:my_quran/features/media_content/data/models/media_models.dart';
import 'package:my_quran/features/media_content/presentation/logic/media_cubit.dart';
import 'package:my_quran/features/media_content/presentation/logic/media_state.dart';
import 'package:my_quran/features/media_content/presentation/view/video_player_screen.dart';
import 'package:my_quran/features/media_content/presentation/widgets/channel_header_widget.dart';
import 'package:my_quran/features/media_content/presentation/widgets/no_internet_widget.dart';
import 'package:my_quran/features/media_content/presentation/widgets/video_list_widget.dart';
import 'package:my_quran/l10n/app_localizations.dart';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MediaContentView extends StatefulWidget {
  const MediaContentView({super.key});

  @override
  State<MediaContentView> createState() => _MediaContentViewState();
}

class _MediaContentViewState extends State<MediaContentView> {
  final ScrollController _scrollController = ScrollController();
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200.h) {
      context.read<MediaCubit>().loadMoreVideos();
    }
  }

  void _selectChannel(YouTubeChannel channel) {
    if (context.read<MediaCubit>().currentYoutubeChannel?.id == channel.id) {
      Navigator.pop(context);
      return;
    }

    Navigator.pop(context); // Close drawer
    context.read<MediaCubit>().fetchChannelData(channel);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Determine the current channel from Cubit for initial UI state if needed
    // However, we rely on BlocBuilder for content.
    final mediaCubit = context.read<MediaCubit>();

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: ColorsManger.whiteGreen,
      drawer: _buildDrawer(context),
      appBar: AppBar(
        backgroundColor: ColorsManger.mainColor,
        elevation: 0,
        title: Text(
          AppLocalizations.of(context)!.islamic_content,
          style: TextStyles.white20w700(context).copyWith(fontFamily: 'Cairo'),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.menu, color: Colors.white),
          onPressed: () => _scaffoldKey.currentState?.openDrawer(),
        ),
        actions: [
          IconButton(
            onPressed: () {
              if (mediaCubit.currentYoutubeChannel != null) {
                mediaCubit.fetchChannelData(mediaCubit.currentYoutubeChannel!);
              }
            },
            icon: const Icon(Icons.refresh, color: Colors.white),
          ),
        ],
      ),
      body: BlocBuilder<MediaCubit, MediaState>(
        builder: (context, state) {
          return state.when(
            initial: () => const Center(child: CircularProgressIndicator()),
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (message) => NoInternetWidget(
              onRetry: () {
                if (mediaCubit.currentYoutubeChannel != null) {
                  mediaCubit.fetchChannelData(
                    mediaCubit.currentYoutubeChannel!,
                  );
                }
              },
            ),
            success:
                (
                  channel,
                  videos,
                  playlists,
                  nextPageToken,
                  selectedVideoIndex,
                  isPaginationLoading,
                  error,
                ) {
                  return Column(
                    children: [
                      ChannelHeaderWidget(
                        channel: channel,
                        selectedChannelInfo:
                            mediaCubit.currentYoutubeChannel ??
                            islamicChannels.first,
                      ),
                      Expanded(
                        child: VideoListWidget(
                          videos: videos,
                          scrollController: _scrollController,
                          isPaginationLoading: isPaginationLoading,
                          onVideoTap: (index) {
                            final cubit = context.read<MediaCubit>();
                            cubit.selectVideo(index);
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => BlocProvider.value(
                                  value: cubit,
                                  child: VideoPlayerScreen(
                                    videos: videos,
                                    initialIndex: index,
                                    channelId:
                                        mediaCubit.currentYoutubeChannel?.id ??
                                        '',
                                  ),
                                ),
                              ),
                            );
                          },
                          onRefresh: () => mediaCubit.fetchChannelData(
                            mediaCubit.currentYoutubeChannel!,
                          ),
                        ),
                      ),
                    ],
                  );
                },
          );
        },
      ),
    );
  }

  Widget _buildDrawer(BuildContext context) {
    // BlocBuilder here ensures the drawer rebuilds when state changes (e.g., loading new channel)
    // enabling us to show the current selection correctly even during loading/error.
    // However, the selected channel ID is stored in the Cubit, not necessarily the State (unless we assume calling fetch updates currentYoutubeChannel first).
    // I updated MediaCubit to update currentYoutubeChannel immediately.
    // So BlocBuilder will trigger, and we read the updated field.
    return BlocBuilder<MediaCubit, MediaState>(
      builder: (context, state) {
        final currentChannelId = context
            .read<MediaCubit>()
            .currentYoutubeChannel
            ?.id;

        final arabicChannels = islamicChannels
            .where((c) => !c.isEnglish)
            .toList();
        final englishChannels = islamicChannels
            .where((c) => c.isEnglish)
            .toList();

        return Drawer(
          child: Column(
            children: [
              DrawerHeader(
                decoration: const BoxDecoration(color: ColorsManger.mainColor),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.video_library_rounded,
                        size: 50,
                        color: Colors.white,
                      ),
                      SizedBox(height: 10.h),
                      Text(
                        AppLocalizations.of(context)!.choose_channel,
                        style: TextStyles.white16w300(context),
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: CustomScrollView(
                  slivers: [
                    _buildSliverSectionHeader(
                      AppLocalizations.of(context)!.arabic_channels,
                    ),
                    _buildSliverChannelList(arabicChannels, currentChannelId),
                    _buildSliverSectionHeader(
                      AppLocalizations.of(context)!.english_channels,
                    ),
                    _buildSliverChannelList(englishChannels, currentChannelId),
                    const SliverToBoxAdapter(child: Divider()),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSliverSectionHeader(String title) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 8.h),
        child: Text(title, style: TextStyles.black16w700(context)),
      ),
    );
  }

  Widget _buildSliverChannelList(
    List<YouTubeChannel> channels,
    String? currentChannelId,
  ) {
    return SliverList(
      delegate: SliverChildBuilderDelegate((context, index) {
        final channel = channels[index];
        final isSelected = currentChannelId == channel.id;
        return ListTile(
          leading:
              channel.profileImage.isNotEmpty && channel.profileImage != '...'
              ? CircleAvatar(
                  backgroundImage: CachedNetworkImageProvider(
                    channel.profileImage,
                  ),
                )
              : CircleAvatar(
                  backgroundColor: ColorsManger.mainColor.withValues(
                    alpha: 0.1,
                  ),
                  child: const Icon(
                    Icons.person,
                    color: ColorsManger.mainColor,
                  ),
                ),
          title: Text(
            channel.name,
            style: isSelected
                ? TextStyles.black16w700(context)
                : TextStyles.black14w500(context),
          ),
          trailing: isSelected
              ? const Icon(Icons.check_circle, color: ColorsManger.mainColor)
              : null,
          onTap: () => _selectChannel(channel),
        );
      }, childCount: channels.length),
    );
  }
}
