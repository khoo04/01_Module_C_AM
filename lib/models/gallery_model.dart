class GalleryModel {
  final int id;
  final String caption;
  final String uploader;
  final String url;
  final int views;
  final int popularity;
  final DateTime timestamp;
  final bool isLiked;

  GalleryModel({
    required this.id,
    required this.caption,
    required this.uploader,
    required this.url,
    required this.views,
    required this.popularity,
    required this.timestamp,
    required this.isLiked,
  });

  factory GalleryModel.fromJson(Map<String, dynamic> json) {
    return GalleryModel(
      id: int.parse(json['id']),
      caption: json['caption'],
      uploader: json['uploader'],
      url: json['image_url'],
      views: json['views'],
      popularity: json['popularity'],
      timestamp: DateTime.parse(json['timestamp']),
      isLiked: json['isLiked'],
    );
  }
}
