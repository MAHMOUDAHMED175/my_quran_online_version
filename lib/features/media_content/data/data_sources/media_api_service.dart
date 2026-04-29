import 'package:my_quran/features/media_content/data/models/channel_model.dart';
import 'package:dio/dio.dart';

class MediaApiService {
  final Dio _dio;
  final String _baseUrl = 'https://www.googleapis.com/youtube/v3';
  final String _apiKey = 'AIzaSyDipF4U91S5uN74cey95XqEYlRkpbRsDA0';

  MediaApiService(this._dio);

  Future<Channel> fetchChannel({required String channelId}) async {
    final response = await _dio.get(
      '$_baseUrl/channels',
      queryParameters: {
        'part': 'snippet, contentDetails, statistics',
        'id': channelId,
        'key': _apiKey,
      },
    );

    if (response.statusCode == 200) {
      final List items = response.data['items'];
      if (items.isNotEmpty) {
        return Channel.fromMap(items[0]);
      } else {
        throw Exception('Channel not found');
      }
    } else {
      throw Exception(
        response.data['error']['message'] ?? 'Failed to fetch channel',
      );
    }
  }
}
