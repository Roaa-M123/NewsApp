import '../../../domain/entity/news_entity/news_entity.dart';
import '../../../domain/base_repository/favorites_base_repository/favourities_base_repository.dart';
import '../../data_source/remote_data_source/fav_remote_datasource.dart';
import '../../models/news_models/get_news_model.dart';

class FavoritesRepository implements FavoritesBaseRepository {
  final FavoritesRemoteDataSource remoteDataSource;

  const FavoritesRepository({required this.remoteDataSource});

  @override
  Future<List<NewsEntity>> getFavorites() async {
    final items = await remoteDataSource.getFavorites();
    return items.map((article) => article.toEntity()).toList();
  }

  @override
  Future<void> saveFavorites(List<NewsEntity> favorites) {
    return remoteDataSource.saveFavorites(
      favorites.map(NewsArticleModel.fromEntity).toList(),
    );
  }
}
