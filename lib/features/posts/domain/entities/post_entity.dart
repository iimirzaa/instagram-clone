
import 'package:equatable/equatable.dart';

class PostEntity extends Equatable {
  final int id;

  // Author information
  final String username;
  final String profileImageUrl;

  // Post information
  final String imageUrl;
  final String caption;
  final String? location;

  // Engagement information
  final int likesCount;
  final int commentsCount;
  final bool isLiked;
  final bool isSaved;

  // Timestamp
  final DateTime createdAt;

  const PostEntity({
    required this.id,
    required this.username,
    required this.profileImageUrl,
    required this.imageUrl,
    required this.caption,
    this.location,
    this.likesCount = 0,
    this.commentsCount = 0,
    this.isLiked = false,
    this.isSaved = false,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [
        id,
        username,
        profileImageUrl,
        imageUrl,
        caption,
        location,
        likesCount,
        commentsCount,
        isLiked,
        isSaved,
        createdAt,
      ];
}
