import 'package:flutter/material.dart';
import 'package:oviora/config/utils.dart';
import 'package:oviora/features/learn/screen/video_card.dart';
import 'package:oviora/model/educational_video.dart';

class PcosLessonVideos extends StatelessWidget {
  final String topicKey;

  const PcosLessonVideos({super.key, required this.topicKey});

  @override
  Widget build(BuildContext context) {
    final videos = (Utils.lessonVideos[topicKey] ?? [])
        .map((e) => EducationalVideo.fromMap(e))
        .toList();

    if (videos.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Related Videos",
          style: Theme.of(
            context,
          ).textTheme.bodyMedium?.copyWith(fontSize: 12, fontWeight: .bold),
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
        SizedBox(height: 10),
      ],
    );
  }
}
