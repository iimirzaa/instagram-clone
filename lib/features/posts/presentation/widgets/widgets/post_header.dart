
import 'package:flutter/material.dart';

import 'package:template/core/theme/theme_x.dart';

class PostHeader extends StatelessWidget {
  final String username;
  final String profileImageUrl;
  final String? location;
  final VoidCallback? onMore;

  const PostHeader({
    super.key,
    required this.username,
    required this.profileImageUrl,
    this.location,
    this.onMore,
  });

  @override
  Widget build(BuildContext context) {
    final dimens = context.dimens;

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: dimens.md,
        vertical: dimens.sm,
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 19,
            backgroundImage: profileImageUrl.isNotEmpty
                ? NetworkImage(profileImageUrl)
                : null,
            child: profileImageUrl.isEmpty
                ? const Icon(Icons.person)
                : null,
          ),

          SizedBox(width: dimens.sm),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  username,
                  style: context.text.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),

                if (location != null && location!.isNotEmpty)
                  Text(
                    location!,
                    style: context.text.bodySmall?.copyWith(
                      color: context.colors.textSecondary,
                    ),
                  ),
              ],
            ),
          ),

          IconButton(
            onPressed: onMore,
            icon: const Icon(Icons.more_horiz),
          ),
        ],
      ),
    );
  }
}
