import 'news_entity.dart';

class NewsPageEntity {
  final List<NewsEntity> articles;
  final int totalResults;

  const NewsPageEntity({required this.articles, required this.totalResults});
}
