import 'package:my_quran/core/services/youtube_service.dart';
import 'package:my_quran/features/media_content/data/data_sources/media_api_service.dart';
import 'package:my_quran/features/media_content/data/models/channel_model.dart';

abstract class MediaRemoteDataSource {
  Future<Channel> getChannel(String channelId);
  Future<Map<String, dynamic>> getChannelVideos(
    String channelId, {
    dynamic nextPageToken,
  });
  Future<List<Map<String, dynamic>>> getChannelPlaylists(
    String channelId,
    String channelName,
  );
  Future<Map<String, dynamic>> getPlaylistVideos(
    String playlistId, {
    int offset,
  });
  Future<Map<String, String>> getChannelMetadata(String channelId);
}

class MediaRemoteDataSourceImpl implements MediaRemoteDataSource {
  final MediaApiService _apiService;
  final YouTubeService _youtubeService;

  MediaRemoteDataSourceImpl(this._apiService, this._youtubeService);

  @override
  Future<Channel> getChannel(String channelId) =>
      _apiService.fetchChannel(channelId: channelId);

  @override
  Future<Map<String, dynamic>> getChannelVideos(
    String channelId, {
    dynamic nextPageToken,
  }) => _youtubeService.getChannelVideosPage(
    channelId,
    previousPage: nextPageToken,
  );

  @override
  Future<List<Map<String, dynamic>>> getChannelPlaylists(
    String channelId,
    String channelName,
  ) => _youtubeService.getChannelPlaylists(
    channelId,
    preferredSearchTerm: channelName,
  );

  @override
  Future<Map<String, dynamic>> getPlaylistVideos(
    String playlistId, {
    int offset = 0,
  }) => _youtubeService.getPlaylistVideosPage(playlistId, offset: offset);

  @override
  Future<Map<String, String>> getChannelMetadata(String channelId) =>
      _youtubeService.getChannelMetadata(channelId);
}
