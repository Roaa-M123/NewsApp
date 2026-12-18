import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';
import '../../../core/assets_file/lottie_paths.dart';
import '../../../core/localization/l10n/app_localizations.dart';
import '../../controllers/favorites_cubit/favorites_cubit.dart';
import '../../widgets/news_widgets/home_app_bar_actions.dart';
import '../../widgets/news_widgets/news_list_view.dart';
import '../../widgets/shared_widgets/empty_view.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: FittedBox(
          fit: BoxFit.scaleDown,
          alignment: AlignmentDirectional.centerStart,
          child: Text(l10n.titleFavorites),
        ),
        actions: const [HomeAppBarActions()],
      ),
      body: BlocBuilder<FavoritesCubit, FavoritesState>(
        builder: (context, state) {
          if (state.articles.isEmpty) {
            return EmptyView(
              message: l10n.noFavorites,
              lottie: const _NoFavoritesAnimation(),
            );
          }
          return NewsListView(articles: state.articles);
        },
      ),
    );
  }
}


class _NoFavoritesAnimation extends StatelessWidget {
  const _NoFavoritesAnimation();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final shortestSide = MediaQuery.sizeOf(context).shortestSide;
    final size = (shortestSide * 0.6).clamp(160.0, 320.0);

    return Lottie.asset(
      isDark ? LottieAssets.noItemsDark : LottieAssets.noItemsLight,
      width: size,
      height: size,
      fit: BoxFit.contain,
      errorBuilder: (context, error, stackTrace) {
        debugPrint('Lottie error: $error');
        // Fall back to the light animation if the dark file is missing.
        if (isDark) {
          return Lottie.asset(
            LottieAssets.noItemsLight,
            width: size,
            height: size,
            fit: BoxFit.contain,
            errorBuilder: (context, error, stack) =>
                Icon(Icons.favorite_border, size: size / 3),
          );
        }
        return Icon(Icons.favorite_border, size: size / 3);
      },
    );
  }
}
