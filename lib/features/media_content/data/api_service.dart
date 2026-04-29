// import 'dart:convert';
// import 'dart:io';
// import 'package:my_quran/features/media_content/data/models/channel_model.dart';
// import 'package:http/http.dart' as http;

// class APIService {
//   APIService._instantiate();

//   static final APIService instance = APIService._instantiate();

//   final String _baseUrl = 'www.googleapis.com';

//   Future<Channel> fetchChannel({required String channelId}) async {
//     Map<String, String> parameters = {
//       'part': 'snippet,contentDetails,statistics',
//       'id': channelId,
//       'key': 'AIzaSyDipF4U91S5uN74cey95XqEYlRkpbRsDA0',
//     };

//     Uri uri = Uri.https(_baseUrl, '/youtube/v3/channels', parameters);

//     var response = await http.get(uri);

//     if (response.statusCode == 200) {
//       Map<String, dynamic> data = json.decode(response.body)['items'][0];
//       return Channel.fromMap(data);
//     } else {
//       throw json.decode(response.body)['error']['message'];
//     }
//   }
// }
