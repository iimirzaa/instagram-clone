
import 'package:flutter/material.dart';

class PostMedia extends StatelessWidget {
  final String imageUrl;

  const PostMedia({
    super.key,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1,
      child: imageUrl.isEmpty
          ? const ColoredBox(
              color: Colors.black12,
              child: Center(
                child: Icon(Icons.image_not_supported_outlined),
              ),
            )
          : Image.network(
              imageUrl,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) {
                return const ColoredBox(
                  color: Colors.black12,
                  child: Center(
                    child: Icon(Icons.broken_image_outlined),
                  ),
                );
              },
              loadingBuilder: (context, child, progress) {
                if (progress == null) return child;

                return const ColoredBox(
                  color: Colors.black12,
                  child: Center(
                    child: CircularProgressIndicator(),
                  ),
                );
              },
            ),
    );
  }
}
