import 'package:dartz/dartz.dart';

import '../../../core/error/failure.dart';
import '../../../domain/entity/news_entity/news_category.dart';
import '../../../domain/entity/news_entity/news_page_entity.dart';
import '../../../domain/entity/news_entity/search_sort_by.dart';
import '../../../domain/base_repository/news_base_repository/news_base_repository.dart';
import '../../data_source/remote_data_source/news_data_source.dart';

class NewsRepository implements NewsBaseRepository {
  final NewsDataSource newsDataSource;

  const NewsRepository({required this.newsDataSource});

  @override
  Future<Either<Failure, NewsPageEntity>> getTopHeadlines({
    required NewsCategory category,
    required int page,
    required int pageSize,
  }) async {
    final response = await newsDataSource.getTopHeadlines(
      category: category,
      page: page,
      pageSize: pageSize,
    );
    return response.map(
          (right) => NewsPageEntity(
        articles: right.articles.map((article) => article.toEntity()).toList(),
        totalResults: right.totalResults,
      ),
    );
  }

  @override
  Future<Either<Failure, NewsPageEntity>> searchNews({
    required String query,
    required SearchSortBy sortBy,
    required int page,
    required int pageSize,
  }) async {
    final response = await newsDataSource.searchNews(
      query: query,
      sortBy: sortBy,
      page: page,
      pageSize: pageSize,
    );
    return response.map(
      (right) => NewsPageEntity(
        articles: right.articles.map((article) => article.toEntity()).toList(),
        totalResults: right.totalResults,
      ),
    );
  }
}
