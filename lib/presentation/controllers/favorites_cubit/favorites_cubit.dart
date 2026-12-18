import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/entity/news_entity/news_entity.dart';
import '../../../domain/base_repository/favorites_base_repository/favourities_base_repository.dart';
part 'favorites_state.dart';


class FavoritesCubit extends Cubit<FavoritesState> {
  FavoritesCubit(this._repository) : super(const FavoritesState([]));

  final FavoritesBaseRepository _repository;

  /// Loads the favorites of the user who is signed in right now.
  Future<void> load() async {
    emit(const FavoritesState([]));
    final items = await _repository.getFavorites();
    if (isClosed) return;
    emit(FavoritesState(items));
  }

  void clear() => emit(const FavoritesState([]));

  Future<void> toggleFavorite(NewsEntity article) async {
    final updated = state.isFavorite(article)
        ? state.articles.where((item) => item != article).toList()
        : [article, ...state.articles];
    emit(FavoritesState(updated));
    await _repository.saveFavorites(updated);
  }
}
