
import 'package:flutter/material.dart';

import 'package:template/features/posts/domain/entities/post_entity.dart';
import 'widgets/post_header.dart';
import 'widgets/post_media.dart';
import 'widgets/post_action_bar.dart';
import 'widgets/post_like_info.dart';
import 'widgets/post_caption.dart';

class PostCard extends StatelessWidget {
  final PostEntity post;

  final VoidCallback? onLike;
  final VoidCallback? onComment;
  final VoidCallback? onShare;
  final VoidCallback? onSave;
  final VoidCallback? onMore;

  const PostCard({
    super.key,
    required this.post,
    this.onLike,
    this.onComment,
    this.onShare,
    this.onSave,
    this.onMore,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PostHeader(
          username: post.username,
          profileImageUrl: post.profileImageUrl,
          location: post.location,
          onMore: onMore,
        ),

        PostMedia(imageUrl: post.imageUrl),

        PostActionBar(
          isLiked: post.isLiked,
          isSaved: post.isSaved,
          onLike: onLike,
          onComment: onComment,
          onShare: onShare,
          onSave: onSave,
        ),

        PostLikeInfo(likesCount: post.likesCount),

        PostCaption(
          username: post.username,
          caption: post.caption,
          commentsCount: post.commentsCount,
          createdAt: post.createdAt,
        ),
      ],
    );
  }
}
