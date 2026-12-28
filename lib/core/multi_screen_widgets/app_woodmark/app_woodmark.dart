import 'package:flutter/material.dart';
class AppWoodMark extends StatelessWidget {
  final double width;

   const AppWoodMark({
    super.key,
    this.width = 180,
  });

  @override
  Widget build(BuildContext context) {
    final logoColor = Theme.of(context).colorScheme.onSurface;

    return Center(
      child: ColorFiltered(
        colorFilter: ColorFilter.mode(
          logoColor,
          BlendMode.srcIn,
        ),
        child: Image.asset(
          'assets/png/Instagram_Logo.png',
          width: width,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}