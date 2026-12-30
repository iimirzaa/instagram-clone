
import 'package:template/core/utils/json.dart';
import 'package:template/features/posts/domain/entities/post_entity.dart';

class PostModel {
  final int id;

  final String username;
  final String profileImageUrl;

  final String imageUrl;
  final String caption;
  final String? location;

  final int likesCount;
  final int commentsCount;

  final DateTime createdAt;

  const PostModel({
    required this.id,
    required this.username,
    required this.profileImageUrl,
    required this.imageUrl,
    required this.caption,
    this.location,
    required this.likesCount,
    required this.commentsCount,
    required this.createdAt,
  });

  factory PostModel.fromJson(Map<String, dynamic> json) {
    return PostModel(
      id: Json.integer(json['id']),
      username: Json.str(json['username']),
      profileImageUrl: Json.str(json['profileImageUrl']),
      imageUrl: Json.str(json['imageUrl']),
      caption: Json.str(json['caption']),
      location: Json.strOrNull(json['location']),
      likesCount: Json.integer(json['likesCount']),
      commentsCount: Json.integer(json['commentsCount']),
      createdAt: Json.dateOrNull(json['createdAt']) ?? DateTime.now(),
    );
  }

  PostEntity toEntity() {
    return PostEntity(
      id: id,
      username: username,
      profileImageUrl: profileImageUrl,
      imageUrl: imageUrl,
      caption: caption,
      location: location,
      likesCount: likesCount,
      commentsCount: commentsCount,
      createdAt: createdAt,
    );
  }
}
