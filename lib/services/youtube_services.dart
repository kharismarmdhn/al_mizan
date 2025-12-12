import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/video.dart';

const String API_KEY =
    "AIzaSyBcjT2yUvZVauSkWcbwXrACrAsqi3vKNrE"; //API KEY
const String BASE_URL = "https://www.googleapis.com/youtube/v3/videos";

class YoutubeService {
  //ini nnti digunakan dengan halaman admin untuk crud, skrng gini dulu
  static const List<String> curatedVideoIds = [
    'sQ2nXo77FNY',
    'YLNPi1gaLXE',
    'UeCmS9IzAq0',
    'P6qD6kM8vQ8',
    's4tXj2t-gCA',
    'J_n_vG-y000',
    'nyKzF-C2S6c',
    '6yC6v-rW9Rk',
    '3a1p5k5Zt4k',
    'Xg8y6q7j9lE',
    '0m8z5q1x2y3',

  ];

  static Future<List<Video>> fetchCuratedVideos() async {
    final String ids = curatedVideoIds.join(',');

    final response = await http.get(
      Uri.parse('$BASE_URL?part=snippet&id=$ids&key=$API_KEY'),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List<dynamic> items = data['items'];

      return items.map((json) {
        final String videoId = json['id'];
        return Video(
          videoId: videoId,
          title: json['snippet']['title'] as String,
          channelTitle: json['snippet']['channelTitle'] as String,
          thumbnailUrl: json['snippet']['thumbnails']['high']['url'] as String,
        );
      }).toList();
    } else {
      print(
        "Gagal memuat video kurasi (Code ${response.statusCode}): ${response.body}",
      );
      return [];
    }
  }
}
