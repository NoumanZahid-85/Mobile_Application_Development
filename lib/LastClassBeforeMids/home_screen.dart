// home_screen.dart
import 'package:flutter/material.dart';
import 'package:labs_work/LastClassBeforeMids/video_player_screen.dart';

const videos = <Map<String, String>>[
  {
    'title': 'Big Buck Bunny — Intro',
    'url':
        'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4',
  },
  {
    'title': 'Elephant Dream',
    'url':
        'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ElephantsDream.mp4',
  },
  {
    'title': 'For Bigger Blazes',
    'url':
        'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerBlazes.mp4',
  },
  {
    'title': 'SubTitle Sample',
    'url':
        'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/SubaruOutbackOnStreetAndDirt.mp4',
  },
];

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _openVideo(BuildContext context, Map<String, String> video) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => VideoPlayerScreen(
          title: video['title']!,
          url: video['url']!,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Learn Hub'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: videos.length,
        itemBuilder: (context, index) {
          final video = videos[index];
          return Card(
            child: ListTile(
              leading: CircleAvatar(child: Text('${index + 1}')),
              title: Text(video['title']!, maxLines: 1, overflow: TextOverflow.ellipsis),
              trailing: const Icon(Icons.play_circle_fill),
              onTap: () => _openVideo(context, video),
            ),
          );
        },
      ),
    );
  }
}
