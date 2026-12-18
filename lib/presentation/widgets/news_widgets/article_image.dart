import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import '../../../core/assets_file/images_paths.dart';

/// Network image with a shimmer while loading and a local asset as fallback.
class ArticleImage extends StatelessWidget {
  const ArticleImage({super.key, required this.imageUrl});

  final String? imageUrl;

  @override
  Widget build(BuildContext context) {
    final url = imageUrl;
    if (url == null) return const _PlaceholderImage();

    final colors = Theme.of(context).colorScheme;
    return CachedNetworkImage(
      imageUrl: url,
      fit: BoxFit.cover,
      width: double.infinity,
      placeholder: (context, url) => Shimmer.fromColors(
        baseColor: colors.outline.withValues(alpha: 0.3),
        highlightColor: colors.outline.withValues(alpha: 0.1),
        child: ColoredBox(color: colors.surface),
      ),
      errorWidget: (context, url, error) => const _PlaceholderImage(),
    );
  }
}

class _PlaceholderImage extends StatelessWidget {
  const _PlaceholderImage();

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      AppImages.newsPlaceholder,
      fit: BoxFit.cover,
      width: double.infinity,
    );
  }
}
