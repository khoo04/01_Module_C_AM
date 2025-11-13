class UserModel {
  final String id;
  final String displayName;
  final String email;
  final String? avatarUrl;

  UserModel({
    required this.id,
    required this.displayName,
    required this.email,
    this.avatarUrl,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      displayName: json['displayName'],
      email: json['email'],
      avatarUrl: json['avatarUrl'],
    );
  }
}
