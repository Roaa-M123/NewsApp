import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import '../../../core/assets_file/lottie_paths.dart';

/// The animation of the search page. It is used for both the empty page and
/// the "no results" page, and it follows the theme: one file for light mode
/// and another for dark mode.
class SearchAnimation extends StatelessWidget {
  const SearchAnimation({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final shortestSide = MediaQuery.sizeOf(context).shortestSide;
    final size = (shortestSide * 0.6).clamp(160.0, 320.0);
    final fallback = Icon(
      Icons.search,
      size: size / 3,
      color: Theme.of(context).colorScheme.outline,
    );

    return Lottie.asset(
      isDark ? LottieAssets.searchDark : LottieAssets.searchLight,
      width: size,
      height: size,
      fit: BoxFit.contain,
      errorBuilder: (context, error, stackTrace) {
        debugPrint('Lottie error: $error');
        return fallback;
      },
    );
  }
}
