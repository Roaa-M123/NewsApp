import 'package:dartz/dartz.dart';

import '../../../core/error/failure.dart';
import '../../entity/news_entity/news_category.dart';
import '../../entity/news_entity/news_page_entity.dart';
import '../../base_repository/news_base_repository/news_base_repository.dart';

class GetTopHeadlinesUseCase {
  final NewsBaseRepository newsBaseRepository;

  const GetTopHeadlinesUseCase({required this.newsBaseRepository});

  Future<Either<Failure, NewsPageEntity>> call({
    required NewsCategory category,
    required int page,
    required int pageSize,
  }) {
    return newsBaseRepository.getTopHeadlines(
      category: category,
      page: page,
      pageSize: pageSize,
    );
  }
}
