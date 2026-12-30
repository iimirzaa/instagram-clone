
import 'package:flutter/material.dart';

import 'package:template/core/theme/theme_x.dart';

class PostLikeInfo extends StatelessWidget {
  final int likesCount;

  const PostLikeInfo({
    super.key,
    required this.likesCount,
  });

  @override
  Widget build(BuildContext context) {
    final dimens = context.dimens;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: dimens.md),
      child: Text(
        '$likesCount likes',
        style: context.text.bodyMedium?.copyWith(
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
