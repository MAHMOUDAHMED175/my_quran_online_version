// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'media_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$YouTubeChannelImpl _$$YouTubeChannelImplFromJson(
  Map<String, dynamic> json,
) => _$YouTubeChannelImpl(
  id: json['id'] as String,
  handle: json['handle'] as String? ?? '',
  name: json['name'] as String,
  subscribers: json['subscribers'] as String? ?? '...',
  videoCount: json['videoCount'] as String? ?? '...',
  profileImage: json['profileImage'] as String? ?? '',
  bannerImage:
      json['bannerImage'] as String? ??
      'https://images.unsplash.com/photo-1585032226651-759b368d7246?q=80&w=1000&auto=format&fit=crop',
  isEnglish: json['isEnglish'] as bool? ?? false,
);

Map<String, dynamic> _$$YouTubeChannelImplToJson(
  _$YouTubeChannelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'handle': instance.handle,
  'name': instance.name,
  'subscribers': instance.subscribers,
  'videoCount': instance.videoCount,
  'profileImage': instance.profileImage,
  'bannerImage': instance.bannerImage,
  'isEnglish': instance.isEnglish,
};

_$YouTubeVideoImpl _$$YouTubeVideoImplFromJson(Map<String, dynamic> json) =>
    _$YouTubeVideoImpl(
      id: json['id'] as String,
      title: json['title'] as String,
      duration: json['duration'] as String,
      thumbnailUrl: json['thumbnailUrl'] as String,
      publishedAt: json['publishedAt'] as String,
    );

Map<String, dynamic> _$$YouTubeVideoImplToJson(_$YouTubeVideoImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'duration': instance.duration,
      'thumbnailUrl': instance.thumbnailUrl,
      'publishedAt': instance.publishedAt,
    };

_$YouTubePlaylistImpl _$$YouTubePlaylistImplFromJson(
  Map<String, dynamic> json,
) => _$YouTubePlaylistImpl(
  id: json['id'] as String,
  title: json['title'] as String,
  videoCount: json['videoCount'] as String,
  thumbnailUrl: json['thumbnailUrl'] as String,
);

Map<String, dynamic> _$$YouTubePlaylistImplToJson(
  _$YouTubePlaylistImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'videoCount': instance.videoCount,
  'thumbnailUrl': instance.thumbnailUrl,
};
