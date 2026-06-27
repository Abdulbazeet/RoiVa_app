import 'package:flutter/material.dart';
import 'package:oviora/config/utils.dart';
import 'package:oviora/features/learn/screen/video_card.dart';
import 'package:oviora/model/educational_video.dart';

class VideoLibrary extends StatelessWidget {
  VideoLibrary({super.key});

  final videos = Utils.lessonVideos.values
      .expand((category) => category)
      .map((e) => EducationalVideo.fromMap(e))
      .toList();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Video Library',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios_new),
        ),
        centerTitle: false,
      ),
      body: SingleChildScrollView(
      child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Text(
                "All Videos",
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontSize: 12,
                  fontWeight: .bold,
                ),
              ),
              SizedBox(height: 10),
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: videos.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  return VideoCard(video: videos[index]);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
