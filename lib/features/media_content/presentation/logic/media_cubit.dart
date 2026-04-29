import 'package:my_quran/core/services/network/api_result.dart';
import 'package:my_quran/features/media_content/data/models/media_models.dart';
import 'package:my_quran/features/media_content/domain/entities/media_entities.dart';
import 'package:my_quran/features/media_content/domain/use_cases/media_use_cases.dart';
import 'package:my_quran/features/media_content/presentation/logic/media_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MediaCubit extends Cubit<MediaState> {
  final GetChannelUseCase _getChannelUseCase;
  final GetChannelVideosUseCase _getChannelVideosUseCase;
  final GetChannelPlaylistsUseCase _getChannelPlaylistsUseCase;
  final GetChannelMetadataUseCase _getChannelMetadataUseCase;
  final GetPlaylistVideosUseCase _getPlaylistVideosUseCase;

  MediaCubit(
    this._getChannelUseCase,
    this._getChannelVideosUseCase,
    this._getChannelPlaylistsUseCase,
    this._getChannelMetadataUseCase,
    this._getPlaylistVideosUseCase,
  ) : super(const MediaState.initial());

  YouTubeChannel? currentYoutubeChannel;

  Future<void> fetchChannelData(YouTubeChannel channel) async {
    currentYoutubeChannel = channel;
    print(
      'MediaCubit: fetchChannelData called for ${channel.id} (${channel.name})',
    );
    emit(const MediaState.loading());

    final metadataResult = await _getChannelMetadataUseCase(channel.id);
    print('MediaCubit: Metadata result received: $metadataResult');

    await metadataResult.when(
      success: (metadata) async {
        final realId = metadata['id'] ?? channel.id;
        print('MediaCubit: Real channel ID resolved: $realId');

        // Execute these in parallel
        print(
          'MediaCubit: Starting parallel fetch for channel, videos, playlists...',
        );
        final results = await Future.wait([
          _getChannelUseCase(realId),
          _getChannelVideosUseCase(realId),
          _getChannelPlaylistsUseCase(realId, channel.name),
        ]);
        print('MediaCubit: Parallel fetch completed');

        final channelResult = results[0] as ApiResult<MediaChannel>;
        final videosResult = results[1] as ApiResult<Map<String, dynamic>>;
        final playlistsResult = results[2] as ApiResult<List<MediaPlaylist>>;

        print('MediaCubit: Channel Result: $channelResult');
        print('MediaCubit: Videos Result: $videosResult');
        print('MediaCubit: Playlists Result: $playlistsResult');

        MediaChannel? channelData;
        Map<String, dynamic>? videoDataMap;
        List<MediaPlaylist>? playlistsData;
        String? errorMessage;

        channelResult.when(
          success: (data) => channelData = data,
          failure: (e) => errorMessage ??= e,
        );

        if (errorMessage == null) {
          videosResult.when(
            success: (data) => videoDataMap = data,
            failure: (e) => errorMessage ??= e,
          );
        }

        if (errorMessage == null) {
          playlistsResult.when(
            success: (data) => playlistsData = data,
            failure: (e) => errorMessage ??= e,
          );
        }

        if (errorMessage == null &&
            channelData != null &&
            videoDataMap != null &&
            playlistsData != null) {
          print(
            'MediaCubit: All data fetched successfully. Emitting success state.',
          );
          emit(
            MediaState.success(
              channel: channelData!,
              videos: videoDataMap!['videos'],
              playlists: playlistsData!,
              nextPageToken: videoDataMap!['nextPage'],
            ),
          );
        } else {
          print('MediaCubit: Error occurred: $errorMessage');
          emit(MediaState.error(errorMessage ?? 'Unknown error'));
        }
      },
      failure: (error) async {
        print('MediaCubit: Metadata fetch failed: $error');
        emit(MediaState.error(error));
      },
    );
  }

  Future<void> fetchPlaylistVideos(String playlistId) async {
    emit(const MediaState.loading());
    final result = await _getPlaylistVideosUseCase(playlistId);
    result.when(
      success: (data) {
        emit(
          MediaState.success(
            channel: const MediaChannel(
              id: '',
              title: '',
              profilePictureUrl: '',
              subscriberCount: '',
              videoCount: '',
            ),
            videos: data['videos'],
            playlists: const [],
            nextPageToken:
                data['nextOffset'], // Using nextOffset as nextPageToken for simplicity
          ),
        );
      },
      failure: (error) => emit(MediaState.error(error)),
    );
  }

  Future<void> loadMorePlaylistVideos(String playlistId) async {
    final currentState = state;
    if (currentState is! MediaSuccessState ||
        currentState.nextPageToken == null ||
        currentState.isPaginationLoading) {
      return;
    }

    final successState = currentState;
    emit(successState.copyWith(isPaginationLoading: true));

    final result = await _getPlaylistVideosUseCase(
      playlistId,
      offset: successState.nextPageToken is int
          ? successState.nextPageToken
          : 0,
    );

    result.when(
      success: (data) {
        emit(
          successState.copyWith(
            videos: [...successState.videos, ...data['videos']],
            nextPageToken: data['nextOffset'],
            isPaginationLoading: false,
          ),
        );
      },
      failure: (error) {
        emit(successState.copyWith(isPaginationLoading: false, error: error));
      },
    );
  }

  void selectVideo(int index) {
    final currentState = state;
    if (currentState is MediaSuccessState) {
      emit(currentState.copyWith(selectedVideoIndex: index));
    }
  }

  Future<void> loadMoreVideos() async {
    final currentState = state;
    if (currentState is! MediaSuccessState ||
        currentState.nextPageToken == null ||
        currentState.isPaginationLoading) {
      return;
    }

    final successState = currentState;
    emit(successState.copyWith(isPaginationLoading: true));

    final result = await _getChannelVideosUseCase(
      successState.channel.id,
      nextPageToken: successState.nextPageToken,
    );

    result.when(
      success: (videoData) {
        emit(
          successState.copyWith(
            videos: [...successState.videos, ...videoData['videos']],
            nextPageToken: videoData['nextPage'],
            isPaginationLoading: false,
          ),
        );
      },
      failure: (error) {
        emit(successState.copyWith(isPaginationLoading: false, error: error));
      },
    );
  }
}
