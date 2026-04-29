import 'package:my_quran/core/services/network/api_result.dart';
import 'package:my_quran/features/media_content/data/data_sources/media_remote_data_source.dart';
import 'package:my_quran/features/media_content/domain/entities/media_entities.dart';
import 'package:my_quran/features/media_content/domain/repository/media_repository.dart';

class MediaRepositoryImpl implements MediaRepository {
  final MediaRemoteDataSource _remoteDataSource;

  MediaRepositoryImpl(this._remoteDataSource);

  @override
  Future<ApiResult<MediaChannel>> getChannel(String channelId) async {
    print('MediaRepositoryImpl: getChannel called for $channelId');
    try {
      final data = await _remoteDataSource.getChannel(channelId);
      print('MediaRepositoryImpl: getChannel success: ${data.title}');
      return ApiResult.success(
        MediaChannel(
          id: data.id,
          title: data.title,
          profilePictureUrl: data.profilePictureUrl,
          subscriberCount: data.subscriberCount,
          videoCount: data.videoCount,
        ),
      );
    } catch (e) {
      print('MediaRepositoryImpl: getChannel failed: $e');
      return ApiResult.failure(e.toString());
    }
  }

  @override
  Future<ApiResult<Map<String, dynamic>>> getChannelVideos(
    String channelId, {
    dynamic nextPageToken,
  }) async {
    print('MediaRepositoryImpl: getChannelVideos called for $channelId');
    try {
      final result = await _remoteDataSource.getChannelVideos(
        channelId,
        nextPageToken: nextPageToken,
      );
      print(
        'MediaRepositoryImpl: getChannelVideos success. Videos count: ${(result['videos'] as List).length}',
      );
      final List videosData = result['videos'];
      final nextPage = result['nextPage'];

      final List<MediaVideo> videos = videosData.map((v) {
        return MediaVideo(
          id: v['id'],
          title: v['title'],
          duration: v['duration'],
          thumbnailUrl: v['thumbnailUrl'],
          publishedAt: v['publishedAt'],
        );
      }).toList();

      return ApiResult.success({'videos': videos, 'nextPage': nextPage});
    } catch (e) {
      print('MediaRepositoryImpl: getChannelVideos failed: $e');
      return ApiResult.failure(e.toString());
    }
  }

  @override
  Future<ApiResult<List<MediaPlaylist>>> getChannelPlaylists(
    String channelId,
    String channelName,
  ) async {
    print('MediaRepositoryImpl: getChannelPlaylists called for $channelId');
    try {
      final playlistsData = await _remoteDataSource.getChannelPlaylists(
        channelId,
        channelName,
      );
      print(
        'MediaRepositoryImpl: getChannelPlaylists success. Count: ${playlistsData.length}',
      );
      final List<MediaPlaylist> playlists = playlistsData.map((p) {
        return MediaPlaylist(
          id: p['id'],
          title: p['title'],
          videoCount: p['videoCount'],
          thumbnailUrl: p['thumbnailUrl'],
        );
      }).toList();
      return ApiResult.success(playlists);
    } catch (e) {
      print('MediaRepositoryImpl: getChannelPlaylists failed: $e');
      return ApiResult.failure(e.toString());
    }
  }

  @override
  Future<ApiResult<Map<String, dynamic>>> getPlaylistVideos(
    String playlistId, {
    int offset = 0,
  }) async {
    print('MediaRepositoryImpl: getPlaylistVideos called for $playlistId');
    try {
      final result = await _remoteDataSource.getPlaylistVideos(
        playlistId,
        offset: offset,
      );
      print(
        'MediaRepositoryImpl: getPlaylistVideos success. Videos count: ${(result['videos'] as List).length}',
      );
      final List videosData = result['videos'];

      final List<MediaVideo> videos = videosData.map((v) {
        return MediaVideo(
          id: v['id'],
          title: v['title'],
          duration: v['duration'],
          thumbnailUrl: v['thumbnailUrl'],
          publishedAt: v['publishedAt'],
        );
      }).toList();

      return ApiResult.success({
        'videos': videos,
        'nextOffset': result['nextOffset'],
        'hasMore': result['hasMore'],
      });
    } catch (e) {
      print('MediaRepositoryImpl: getPlaylistVideos failed: $e');
      return ApiResult.failure(e.toString());
    }
  }

  @override
  Future<ApiResult<Map<String, String>>> getChannelMetadata(
    String channelId,
  ) async {
    print('MediaRepositoryImpl: getChannelMetadata called for $channelId');
    try {
      final metadata = await _remoteDataSource.getChannelMetadata(channelId);
      print('MediaRepositoryImpl: getChannelMetadata success: $metadata');
      return ApiResult.success(metadata);
    } catch (e) {
      print('MediaRepositoryImpl: getChannelMetadata failed: $e');
      return ApiResult.failure(e.toString());
    }
  }
}
