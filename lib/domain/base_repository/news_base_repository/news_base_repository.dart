import 'package:dartz/dartz.dart';
import '../../../core/error/failure.dart';
import '../../entity/news_entity/news_category.dart';
import '../../entity/news_entity/news_page_entity.dart';
import '../../entity/news_entity/search_sort_by.dart';

abstract class NewsBaseRepository {
  Future<Either<Failure, NewsPageEntity>> getTopHeadlines({
    required NewsCategory category,
    required int page,
    required int pageSize,
  });

  Future<Either<Failure, NewsPageEntity>> searchNews({
    required String query,
    required SearchSortBy sortBy,
    required int page,
    required int pageSize,
  });
}
