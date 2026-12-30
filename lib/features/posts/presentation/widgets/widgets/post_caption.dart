
import 'package:flutter/material.dart';

import 'package:template/core/theme/theme_x.dart';

class PostCaption extends StatelessWidget {
  final String username;
  final String caption;
  final int commentsCount;
  final DateTime createdAt;

  const PostCaption({
    super.key,
    required this.username,
    required this.caption,
    required this.commentsCount,
    required this.createdAt,
  });

  @override
  Widget build(BuildContext context) {
    final dimens = context.dimens;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        dimens.md,
        dimens.xs,
        dimens.md,
        dimens.md,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: '$username ',
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                TextSpan(text: caption),
              ],
            ),
            style: context.text.bodyMedium,
          ),

          if (commentsCount > 0) ...[
            SizedBox(height: dimens.xs),
            Text(
              'View all $commentsCount comments',
              style: context.text.bodySmall?.copyWith(
                color: context.colors.textSecondary,
              ),
            ),
          ],

          SizedBox(height: dimens.xs),

          Text(
            _formatDate(createdAt),
            style: context.text.labelSmall?.copyWith(
              color: context.colors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    final difference = DateTime.now().difference(date);

    if (difference.inDays > 0) {
      return '${difference.inDays} DAYS AGO';
    }

    if (difference.inHours > 0) {
      return '${difference.inHours} HOURS AGO';
    }

    if (difference.inMinutes > 0) {
      return '${difference.inMinutes} MINUTES AGO';
    }

    return 'JUST NOW';
  }
}
