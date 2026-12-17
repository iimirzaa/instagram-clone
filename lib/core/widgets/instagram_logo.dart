
import 'package:flutter/material.dart';

class InstagramLogo extends StatelessWidget {
  final double width;

  const InstagramLogo({
    super.key,
    this.width = 180,
  });

  @override
  Widget build(BuildContext context) {
    final logoColor = Theme.of(context).colorScheme.onSurface;

    return ColorFiltered(
      colorFilter: ColorFilter.mode(
        logoColor,
        BlendMode.srcIn,
      ),
      child: Image.asset(
        'asset/logo/Instagram_Logo.png',
        width: width,
        fit: BoxFit.contain,
      ),
    );
  }
}
