import 'package:my_quran/core/services/network/api_result.dart';
import 'package:my_quran/features/media_content/domain/entities/media_entities.dart';

abstract class MediaRepository {
  Future<ApiResult<MediaChannel>> getChannel(String channelId);
  Future<ApiResult<Map<String, dynamic>>> getChannelVideos(
    String channelId, {
    dynamic nextPageToken,
  });
  Future<ApiResult<List<MediaPlaylist>>> getChannelPlaylists(
    String channelId,
    String channelName,
  );
  Future<ApiResult<Map<String, dynamic>>> getPlaylistVideos(
    String playlistId, {
    int offset,
  });
  Future<ApiResult<Map<String, String>>> getChannelMetadata(String channelId);
}
