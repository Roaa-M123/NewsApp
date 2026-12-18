import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/localization/l10n/app_localizations.dart';
import '../../../domain/entity/news_entity/news_entity.dart';
import '../../controllers/favorites_cubit/favorites_cubit.dart';

class FavoriteButton extends StatelessWidget {
  const FavoriteButton({super.key, required this.article});

  final NewsEntity article;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return BlocBuilder<FavoritesCubit, FavoritesState>(
      builder: (context, state) {
        final isFavorite = state.isFavorite(article);
        return IconButton(
          tooltip: isFavorite ? l10n.removeFromFavorites : l10n.addToFavorites,
          onPressed: () => context.read<FavoritesCubit>().toggleFavorite(article),
          icon: Icon(
            isFavorite ? Icons.favorite : Icons.favorite_border,
            color: Theme.of(context).colorScheme.primary,
          ),
        );
      },
    );
  }
}
