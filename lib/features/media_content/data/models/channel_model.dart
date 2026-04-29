import 'package:freezed_annotation/freezed_annotation.dart';

part 'channel_model.freezed.dart';
part 'channel_model.g.dart';

@freezed
class Channel with _$Channel {
  const factory Channel({
    required String id,
    required String title,
    required String profilePictureUrl,
    required String subscriberCount,
    required String videoCount,
  }) = _Channel;

  factory Channel.fromJson(Map<String, dynamic> json) =>
      _$ChannelFromJson(json);

  factory Channel.fromMap(Map<String, dynamic> map) {
    return Channel(
      id: map['id'] ?? '',
      title: map['snippet']['title'] ?? '',
      profilePictureUrl: map['snippet']['thumbnails']['default']['url'] ?? '',
      subscriberCount: map['statistics']['subscriberCount']?.toString() ?? '0',
      videoCount: map['statistics']['videoCount']?.toString() ?? '0',
    );
  }
}
