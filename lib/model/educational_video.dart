import 'dart:convert';

// ignore_for_file: public_member_api_docs, sort_constructors_first
class EducationalVideo {
  final String title;
  final String description;
  final String youtubeId;
  EducationalVideo({
    required this.title,
    required this.description,
    required this.youtubeId,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'title': title,
      'description': description,
      'youtubeId': youtubeId,
    };
  }

  factory EducationalVideo.fromMap(Map<String, dynamic> map) {
    return EducationalVideo(
      title: map['title'] as String,
      description: map['description'] as String,
      youtubeId: map['youtubeId'] as String,
    );
  }

  String toJson() => json.encode(toMap());
  String get thumbnail => 'https://img.youtube.com/vi/$youtubeId/hqdefault.jpg';

  factory EducationalVideo.fromJson(String source) =>
      EducationalVideo.fromMap(json.decode(source) as Map<String, dynamic>);
}
