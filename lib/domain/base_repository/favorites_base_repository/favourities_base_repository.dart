import '../../entity/news_entity/news_entity.dart';

abstract class FavoritesBaseRepository {
  Future<List<NewsEntity>>  getFavorites();

  Future<void> saveFavorites(List<NewsEntity> favorites);
}
