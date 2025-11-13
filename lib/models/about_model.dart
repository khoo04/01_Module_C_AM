class AboutModel {
  final int id;
  final String title;
  final String imageUrl;
  final String body;

  AboutModel(
      {required this.id,
      required this.title,
      required this.imageUrl,
      required this.body});

  factory AboutModel.fromJson(Map<String, dynamic> json) {
    return AboutModel(
      id: int.parse(json['id']),
      title: json['title'],
      imageUrl: json['image_url'],
      body: json['body'],
    );
  }
}
