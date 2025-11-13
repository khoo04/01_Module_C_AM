class VideoModel {
  final int id;
  final String title;
  final int duration;
  final String durationFormatted;
  final String videoUrl;
  final String thumbnailUrl;
  final int views;
  final DateTime timestamp;
  final String description;
  final bool isLiked;

  VideoModel({
    required this.id,
    required this.title,
    required this.duration,
    required this.durationFormatted,
    required this.description,
    required this.isLiked,
    required this.thumbnailUrl,
    required this.timestamp,
    required this.videoUrl,
    required this.views,
  });

  factory VideoModel.fromJson(Map<String, dynamic> json) {
    return VideoModel(
      id: int.parse(json['id']),
      title: json['title'],
      duration: json['duration'],
      durationFormatted: json['duration_formatted'],
      description: json['description'],
      isLiked: json['isLiked'],
      thumbnailUrl: json["thumbnail_url"],
      timestamp: DateTime.parse(json["timestamp"]),
      videoUrl: json["video_url"],
      views: json["views"],
    );
  }
}
