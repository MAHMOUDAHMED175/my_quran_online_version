import 'package:collection/collection.dart';
import 'package:flutter/foundation.dart';
import 'package:youtube_explode_dart/youtube_explode_dart.dart';
import 'package:dio/dio.dart';
import 'dart:convert';

class YouTubeService {
  final _yt = YoutubeExplode();

  /// Resolves any input (ID, Handle, or URL) into a [Channel] object.
  Future<Channel?> _resolveChannel(String idOrUrl) async {
    print('YouTubeService: _resolveChannel called for $idOrUrl');
    try {
      // 0. Handle full URLs
      if (idOrUrl.contains('youtube.com/') || idOrUrl.contains('youtu.be/')) {
        if (idOrUrl.contains('/@')) {
          final parts = idOrUrl.split('/@');
          if (parts.length > 1) {
            final handle = '@${parts[1].split('?').first.split('/').first}';
            final ch = ChannelHandle.parseChannelHandle(handle);
            if (ch != null) {
              final result = await _yt.channels.getByHandle(ch);
              print(
                'YouTubeService: Resolved by handle (URL): ${result.title}',
              );
              return result;
            }
          }
        }
        // General URL resolution if the above didn't catch specific handles
      }

      // 1. Try as ChannelHandle (starting with @)
      if (idOrUrl.startsWith('@')) {
        final handle = ChannelHandle.parseChannelHandle(idOrUrl);
        if (handle != null) {
          final result = await _yt.channels.getByHandle(handle);
          print('YouTubeService: Resolved by handle: ${result.title}');
          return result;
        }
      }

      // 2. Try as ChannelId
      try {
        final cid = ChannelId.parseChannelId(idOrUrl);
        if (cid != null) {
          final result = await _yt.channels.get(cid);
          print('YouTubeService: Resolved by ID: ${result.title}');
          return result;
        }
      } catch (_) {}

      // 3. Try as Username
      try {
        final username = Username.parseUsername(idOrUrl);
        if (username != null) {
          final result = await _yt.channels.getByUsername(username);
          print('YouTubeService: Resolved by username: ${result.title}');
          return result;
        }
      } catch (_) {}

      // 4. Try as full Handle (if user didn't include @ but meant it)
      try {
        final handle = ChannelHandle.parseChannelHandle('@$idOrUrl');
        if (handle != null) {
          final result = await _yt.channels.getByHandle(handle);
          print('YouTubeService: Resolved by implicit handle: ${result.title}');
          return result;
        }
      } catch (_) {}

      print('YouTubeService: Failed to resolve channel for $idOrUrl');
      return null;
    } catch (e) {
      debugPrint('Error resolving channel ($idOrUrl): $e');
      print('YouTubeService: Error resolving channel ($idOrUrl): $e');
      return null;
    }
  }

  Future<Map<String, String>> getChannelMetadata(String channelId) async {
    print('YouTubeService: getChannelMetadata called for $channelId');
    try {
      final channel = await _resolveChannel(channelId);
      if (channel == null) {
        debugPrint('Channel not found: $channelId');
        print('YouTubeService: Channel not found: $channelId');
        return {
          'id': channelId,
          'name': 'غير معروف',
          'subscribers': '...',
          'videoCount': '...',
          'profileImage': '',
        };
      }

      // 2. Attempt to get video count from search results for more accuracy
      String videoCount = '...';
      String subscribers = _formatCount(channel.subscribersCount ?? 0);

      try {
        final searchResult = await _yt.search.search(
          channel.id.value,
          filter: TypeFilters.channel,
        );
        final searchChannel = searchResult
            .whereType<SearchChannel>()
            .firstWhereOrNull((c) => c.id == channel.id);

        if (searchChannel != null) {
          videoCount = searchChannel.videoCount.toString();
          if (searchChannel != null) {
            videoCount = searchChannel.videoCount.toString();
          }
        }
      } catch (_) {}

      print('YouTubeService: Metadata retrieved for ${channel.title}');
      return {
        'id': channel.id.value,
        'name': channel.title,
        'subscribers': subscribers == '0' ? '...' : subscribers,
        'videoCount': videoCount,
        'profileImage': channel.logoUrl,
      };
    } catch (e) {
      debugPrint('Error getting channel metadata: $e');
      print('YouTubeService: Error getting channel metadata: $e');
      return {
        'id': channelId,
        'name': '...',
        'subscribers': '...',
        'videoCount': '...',
        'profileImage': '',
      };
    }
  }

  /// Fetches a page of videos from a channel.
  /// If [previousPage] is provided, it fetches the next page.
  Future<Map<String, dynamic>> getChannelVideosPage(
    String channelId, {
    dynamic previousPage,
  }) async {
    print('YouTubeService: getChannelVideosPage called for $channelId');
    try {
      ChannelUploadsList? page;

      if (previousPage != null && previousPage is ChannelUploadsList) {
        page = await previousPage.nextPage();
      } else {
        final channel = await _resolveChannel(channelId);
        if (channel == null) return {'videos': [], 'nextPage': null};
        page = await _yt.channels.getUploadsFromPage(channel.id);
      }

      if (page == null) return {'videos': [], 'nextPage': null};

      final videos = page
          .map(
            (v) => {
              'id': v.id.value,
              'title': v.title,
              'duration': v.duration?.toString().split('.').first ?? '00:00',
              'thumbnailUrl': v.thumbnails.highResUrl,
              'publishedAt': _formatDate(v.uploadDate),
            },
          )
          .toList();

      print('YouTubeService: Fetched ${videos.length} videos');
      return {'videos': videos, 'nextPage': page};
    } catch (e) {
      debugPrint('Error fetching channel videos page: $e');
      print('YouTubeService: Error fetching channel videos page: $e');
      return {'videos': [], 'nextPage': null};
    }
  }

  /// Fetches a page of videos from a playlist.
  /// Note: The library uses a Stream for all videos, so we simulate pagination by taking batches.
  /// Or we can use PlaylistPage directly if we want real continuation.
  Future<Map<String, dynamic>> getPlaylistVideosPage(
    String playlistId, {
    int offset = 0,
    int limit = 30,
  }) async {
    print('YouTubeService: getPlaylistVideosPage called for $playlistId');
    try {
      // Small optimization: getVideos returns a stream that we can skip/take
      final videosStream = _yt.playlists.getVideos(playlistId);
      final videos = await videosStream.skip(offset).take(limit).toList();

      final mappedVideos = videos
          .map(
            (v) => {
              'id': v.id.value,
              'title': v.title,
              'duration': v.duration?.toString().split('.').first ?? '00:00',
              'thumbnailUrl': v.thumbnails.highResUrl,
              'publishedAt': _formatDate(v.uploadDate),
            },
          )
          .toList();

      return {
        'videos': mappedVideos,
        'nextOffset': offset + mappedVideos.length,
        'hasMore': mappedVideos.length == limit,
      };
    } catch (e) {
      debugPrint('Error fetching playlist videos page: $e');
      print('YouTubeService: Error fetching playlist videos page: $e');
      return {'videos': [], 'nextOffset': offset, 'hasMore': false};
    }
  }

  Future<List<Map<String, dynamic>>> getChannelPlaylists(
    String channelId, {
    String? preferredSearchTerm,
  }) async {
    print('YouTubeService: getChannelPlaylists called for $channelId');
    try {
      final channel = await _resolveChannel(channelId);
      if (channel == null) return [];

      // Scrape the playlists tab directly
      return await _scrapeChannelPlaylists(channel.id.value);
    } catch (e) {
      debugPrint('Error getting playlists: $e');
      print('YouTubeService: Error getting playlists: $e');
      return [];
    }
  }

  Future<List<Map<String, dynamic>>> _scrapeChannelPlaylists(
    String channelId,
  ) async {
    try {
      debugPrint('Scraping playlists for channel: $channelId');
      print('YouTubeService: Scraping playlists for channel: $channelId');
      final response = await Dio().get(
        'https://www.youtube.com/channel/$channelId/playlists',
        options: Options(
          headers: {
            'User-Agent':
                'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36',
          },
          receiveTimeout: const Duration(seconds: 10),
        ),
      );

      final html = response.data.toString();
      // Extract ytInitialData
      final jsonStart = html.indexOf('var ytInitialData = {');
      if (jsonStart == -1) return [];

      final jsonEnd = html.indexOf('};', jsonStart);
      if (jsonEnd == -1) return [];

      final jsonString = html.substring(jsonStart + 20, jsonEnd + 1);
      final data = json.decode(jsonString);

      // Navigate JSON manually to find grid items without extensions
      final tabs =
          data['contents']?['twoColumnBrowseResultsRenderer']?['tabs'] as List?;
      if (tabs == null) return [];

      Map<String, dynamic>? playlistsTab;
      for (var t in tabs) {
        if (t['tabRenderer']?['selected'] == true ||
            t['tabRenderer']?['title'] == 'Playlists') {
          playlistsTab = t;
          break;
        }
      }

      final contents =
          playlistsTab?['tabRenderer']?['content']?['sectionListRenderer']?['contents']
              as List?;
      if (contents == null) return [];

      Map<String, dynamic>? itemSection;
      for (var c in contents) {
        if (c['itemSectionRenderer'] != null) {
          itemSection = c;
          break;
        }
      }

      final sectionContents =
          itemSection?['itemSectionRenderer']?['contents'] as List?;
      if (sectionContents == null) return [];

      List? gridItems;
      for (var c in sectionContents) {
        if (c['gridRenderer'] != null) {
          gridItems = c['gridRenderer']?['items'] as List?;
          break;
        }
      }

      if (gridItems == null) return [];

      final List<Map<String, dynamic>> playlists = [];

      for (var item in gridItems) {
        final gridPlaylist = item['gridPlaylistRenderer'];
        if (gridPlaylist != null) {
          final title = gridPlaylist['title']?['runs']?[0]['text'] ?? '';
          final playlistId = gridPlaylist['playlistId'] ?? '';
          final thumb =
              gridPlaylist['thumbnail']?['thumbnails']?[0]['url'] ?? '';
          final videoCount =
              gridPlaylist['videoCountText']?['runs']?[0]['text'] ?? '0';

          if (playlistId.isNotEmpty) {
            playlists.add({
              'id': playlistId,
              'title': title,
              'videoCount': videoCount.replaceAll(RegExp(r'[^0-9]'), ''),
              'thumbnailUrl': thumb.startsWith('//') ? 'https:$thumb' : thumb,
            });
          }
        }
      }

      debugPrint('Scraped ${playlists.length} playlists');
      print('YouTubeService: Scraped ${playlists.length} playlists');
      return playlists;
    } catch (e) {
      debugPrint('Error scraping playlists: $e');
      print('YouTubeService: Error scraping playlists: $e');
      return [];
    }
  }

  Future<List<Map<String, dynamic>>> getChannelVideos(String channelId) async {
    final result = await getChannelVideosPage(channelId);
    return List<Map<String, dynamic>>.from(result['videos']);
  }

  Future<List<Map<String, dynamic>>> getPlaylistVideos(
    String playlistId,
  ) async {
    final result = await getPlaylistVideosPage(playlistId);
    return List<Map<String, dynamic>>.from(result['videos']);
  }

  String _formatCount(int count) {
    if (count >= 1000000) {
      return '${(count / 1000000).toStringAsFixed(1)}M';
    } else if (count >= 1000) {
      return '${(count / 1000).toStringAsFixed(1)}K';
    }
    return count.toString();
  }

  String _formatDate(DateTime? date) {
    if (date == null) return '';
    final now = DateTime.now();
    final diff = now.difference(date);
    if (diff.inDays > 365) return 'years_ago:${(diff.inDays / 365).floor()}';
    if (diff.inDays > 30) return 'months_ago:${(diff.inDays / 30).floor()}';
    if (diff.inDays > 0) return 'days_ago:${diff.inDays}';
    return 'today_label';
  }

  void dispose() {
    _yt.close();
  }
}
