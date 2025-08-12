import 'dart:convert';

class UserPostModel {
  final String name;
  final String subtitle;
  final String photo;
  final String image;
  final String label;

  UserPostModel({
    required this.subtitle,
    required this.name,
    required this.photo,
    required this.image,
    required this.label,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'subtitle': subtitle,
      'photo': photo,
      'image': image,
      'label': label,
    };
  }

  factory UserPostModel.fromMap(Map<String, dynamic> map) {
    return UserPostModel(
      subtitle: map['subtitle'],
      name: map['name'],
      photo: map['photo'] ?? 'assets/profile_default.jpg',
      image: map['image'] ?? 'assets/image_post_default.jpg',
      label: map['label'],
    );
  }

  String toJson() => json.encode(toMap());

  factory UserPostModel.fromJson(String source) =>
      UserPostModel.fromMap(json.decode(source));
}
