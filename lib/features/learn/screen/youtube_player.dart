import 'package:flutter/material.dart';
import 'package:oviora/model/educational_video.dart';
import 'package:youtube_player_iframe/youtube_player_iframe.dart';

class YoutubePlayerPage extends StatefulWidget {
  final EducationalVideo video;

  const YoutubePlayerPage({super.key, required this.video});

  @override
  State<YoutubePlayerPage> createState() => _YoutubePlayerPageState();
}

class _YoutubePlayerPageState extends State<YoutubePlayerPage> {
  late YoutubePlayerController controller;

  @override
  void initState() {
    super.initState();

    controller = YoutubePlayerController(
      params: const YoutubePlayerParams(
        showControls: true,
        showFullscreenButton: true,
      ),
    );

    controller.loadVideoById(videoId: widget.video.youtubeId);
  }

  @override
  void dispose() {
    controller.close();
    super.dispose();
  }

  bool isOffline = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.video.title,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: isOffline
          ? Center(child: Text('No internet connection. Video unavailable.'))
          : YoutubePlayer(controller: controller),
    );
  }
}
