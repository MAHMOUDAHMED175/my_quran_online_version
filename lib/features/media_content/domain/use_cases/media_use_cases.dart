import 'package:my_quran/core/services/network/api_result.dart';
import 'package:my_quran/features/media_content/domain/entities/media_entities.dart';
import 'package:my_quran/features/media_content/domain/repository/media_repository.dart';

class GetChannelUseCase {
  final MediaRepository _repository;

  GetChannelUseCase(this._repository);

  Future<ApiResult<MediaChannel>> call(String channelId) {
    return _repository.getChannel(channelId);
  }
}

class GetChannelVideosUseCase {
  final MediaRepository _repository;

  GetChannelVideosUseCase(this._repository);

  Future<ApiResult<Map<String, dynamic>>> call(
    String channelId, {
    dynamic nextPageToken,
  }) {
    return _repository.getChannelVideos(
      channelId,
      nextPageToken: nextPageToken,
    );
  }
}

class GetChannelPlaylistsUseCase {
  final MediaRepository _repository;

  GetChannelPlaylistsUseCase(this._repository);

  Future<ApiResult<List<MediaPlaylist>>> call(
    String channelId,
    String channelName,
  ) {
    return _repository.getChannelPlaylists(channelId, channelName);
  }
}

class GetPlaylistVideosUseCase {
  final MediaRepository _repository;

  GetPlaylistVideosUseCase(this._repository);

  Future<ApiResult<Map<String, dynamic>>> call(
    String playlistId, {
    int offset = 0,
  }) {
    return _repository.getPlaylistVideos(playlistId, offset: offset);
  }
}

class GetChannelMetadataUseCase {
  final MediaRepository _repository;

  GetChannelMetadataUseCase(this._repository);

  Future<ApiResult<Map<String, String>>> call(String channelId) {
    return _repository.getChannelMetadata(channelId);
  }
}
