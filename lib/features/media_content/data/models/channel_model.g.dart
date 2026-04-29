// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'channel_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ChannelImpl _$$ChannelImplFromJson(Map<String, dynamic> json) =>
    _$ChannelImpl(
      id: json['id'] as String,
      title: json['title'] as String,
      profilePictureUrl: json['profilePictureUrl'] as String,
      subscriberCount: json['subscriberCount'] as String,
      videoCount: json['videoCount'] as String,
    );

Map<String, dynamic> _$$ChannelImplToJson(_$ChannelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'profilePictureUrl': instance.profilePictureUrl,
      'subscriberCount': instance.subscriberCount,
      'videoCount': instance.videoCount,
    };
