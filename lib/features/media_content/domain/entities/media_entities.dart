import 'package:equatable/equatable.dart';

class MediaChannel extends Equatable {
  final String id;
  final String title;
  final String profilePictureUrl;
  final String subscriberCount;
  final String videoCount;

  const MediaChannel({
    required this.id,
    required this.title,
    required this.profilePictureUrl,
    required this.subscriberCount,
    required this.videoCount,
  });

  @override
  List<Object?> get props => [
    id,
    title,
    profilePictureUrl,
    subscriberCount,
    videoCount,
  ];
}

class MediaVideo extends Equatable {
  final String id;
  final String title;
  final String duration;
  final String thumbnailUrl;
  final String publishedAt;

  const MediaVideo({
    required this.id,
    required this.title,
    required this.duration,
    required this.thumbnailUrl,
    required this.publishedAt,
  });

  @override
  List<Object?> get props => [id, title, duration, thumbnailUrl, publishedAt];
}

class MediaPlaylist extends Equatable {
  final String id;
  final String title;
  final String videoCount;
  final String thumbnailUrl;

  const MediaPlaylist({
    required this.id,
    required this.title,
    required this.videoCount,
    required this.thumbnailUrl,
  });

  @override
  List<Object?> get props => [id, title, videoCount, thumbnailUrl];
}
