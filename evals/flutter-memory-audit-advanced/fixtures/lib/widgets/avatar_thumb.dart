import 'package:flutter/material.dart';

/// Displays a small user avatar with explicit decode bounds.
class AvatarThumb extends StatelessWidget {
  const AvatarThumb({required this.url, super.key});

  final String url;

  @override
  Widget build(BuildContext context) {
    return Image.network(
      url,
      width: 48,
      height: 48,
      cacheWidth: 96,
      cacheHeight: 96,
      fit: BoxFit.cover,
    );
  }
}
