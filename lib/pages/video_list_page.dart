import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/video.dart';
import '../services/youtube_services.dart';

class VideoListPage extends StatelessWidget {
  const VideoListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kajian Keuangan'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white, 
      ),
      body: FutureBuilder<List<Video>>(
        future: YoutubeService.fetchCuratedVideos(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("Tidak ada video"));
          }

          return ListView.builder(
            itemCount: snapshot.data!.length,
            itemBuilder: (context, index) {
              final video = snapshot.data![index];
              return Card( 
                margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(10),
                  leading: ClipRRect( 
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(
                      video.thumbnailUrl,
                      width: 100,
                      height: 60, 
                      fit: BoxFit.cover,
                      errorBuilder: (ctx, err, stack) => Container(
                        width: 100, height: 60, color: Colors.grey[300], child: const Icon(Icons.error)
                      ),
                    ),
                  ),
                  title: Text(
                    video.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(video.channelTitle),
                  onTap: () async {
                    
                    final uri = Uri.parse('https://www.youtube.com/watch?v=${video.videoId}');
                    await launchUrl(uri, mode: LaunchMode.externalApplication);
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}