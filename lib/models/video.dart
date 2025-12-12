class Video {
  final String videoId;
  final String title;
  final String thumbnailUrl;
  final String channelTitle;

  Video({
    required this.videoId,
    required this.title,
    required this.thumbnailUrl,
    required this.channelTitle,
  });

  factory Video.fromJson(Map<String, dynamic> json) {
    return Video(
      // respon API YT
      videoId: json['id'] as String,
      title: json['snippet']['title'] as String,
      channelTitle: json['snippet']['channelTitle'] as String,
      thumbnailUrl: json['snippet']['thumbnails']['high']['url'] as String,
    );
  }
}
