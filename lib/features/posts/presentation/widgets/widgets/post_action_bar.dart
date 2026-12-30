
import 'package:flutter/material.dart';

import 'package:template/core/theme/theme_x.dart';

class PostActionBar extends StatelessWidget {
  final bool isLiked;
  final bool isSaved;

  final VoidCallback? onLike;
  final VoidCallback? onComment;
  final VoidCallback? onShare;
  final VoidCallback? onSave;

  const PostActionBar({
    super.key,
    required this.isLiked,
    required this.isSaved,
    this.onLike,
    this.onComment,
    this.onShare,
    this.onSave,
  });

  @override
  Widget build(BuildContext context) {
    final dimens = context.dimens;

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: dimens.md,
        vertical: dimens.xs,
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: onLike,
            icon: Icon(
              isLiked ? Icons.favorite : Icons.favorite_border,
              color: isLiked ? Colors.red : null,
            ),
          ),

          IconButton(
            onPressed: onComment,
            icon: const Icon(Icons.mode_comment_outlined),
          ),

          IconButton(
            onPressed: onShare,
            icon: const Icon(Icons.send_outlined),
          ),

          const Spacer(),

          IconButton(
            onPressed: onSave,
            icon: Icon(
              isSaved
                  ? Icons.bookmark
                  : Icons.bookmark_border,
            ),
          ),
        ],
      ),
    );
  }
}
