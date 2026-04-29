import 'package:my_quran/features/media_content/domain/entities/media_entities.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'media_state.freezed.dart';

@freezed
class MediaState with _$MediaState {
  const factory MediaState.initial() = _Initial;
  const factory MediaState.loading() = _Loading;
  const factory MediaState.success({
    required MediaChannel channel,
    required List<MediaVideo> videos,
    required List<MediaPlaylist> playlists,
    dynamic nextPageToken,
    @Default(0) int selectedVideoIndex,
    @Default(false) bool isPaginationLoading,
    String? error,
  }) = MediaSuccessState;
  const factory MediaState.error(String message) = _Error;
}
