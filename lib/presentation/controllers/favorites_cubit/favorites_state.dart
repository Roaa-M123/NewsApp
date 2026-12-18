part of 'favorites_cubit.dart';

class FavoritesState {
  final List<NewsEntity> articles;

  const FavoritesState(this.articles);

  bool isFavorite(NewsEntity article) => articles.contains(article);
}
