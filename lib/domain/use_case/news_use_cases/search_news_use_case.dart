import 'package:dartz/dartz.dart';

import '../../../core/error/failure.dart';
import '../../../core/utils/search_query.dart';
import '../../entity/news_entity/news_page_entity.dart';
import '../../entity/news_entity/search_sort_by.dart';
import '../../base_repository/news_base_repository/news_base_repository.dart';

class SearchNewsUseCase {
  final NewsBaseRepository newsBaseRepository;

  const SearchNewsUseCase({required this.newsBaseRepository});

  Future<Either<Failure, NewsPageEntity>> call({
    required String query,
    required SearchSortBy sortBy,
    required int page,
    required int pageSize,
  }) {
    return newsBaseRepository.searchNews(
      query: buildSearchQuery(query),
      sortBy: sortBy,
      page: page,
      pageSize: pageSize,
    );
  }
}
