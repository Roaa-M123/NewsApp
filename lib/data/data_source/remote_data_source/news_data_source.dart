import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../../core/error/failure.dart';
import '../../../core/network/api_client.dart';
import '../../../core/network/dio_failure_mapper.dart';
import '../../../core/network/end_points.dart';
import '../../../domain/entity/news_entity/news_category.dart';
import '../../../domain/entity/news_entity/search_sort_by.dart';
import '../../models/news_models/get_news_model.dart';

class NewsDataSource {
  final ApiClient _apiClient;

  const NewsDataSource({required this._apiClient});

  Future<Either<Failure, NewsModel>> getTopHeadlines({
    required NewsCategory category,
    required int page,
    required int pageSize,
  }) async {
    try {
      final response = await _apiClient.getData(
        endPointPath: EndPoints.topHeadLines,
        queryParameters: {
          'country': 'us',
          'category': category.apiValue,
          'page': page,
          'pageSize': pageSize,
        },
      );
      return Right(NewsModel.fromJson(response.data as Map<String, dynamic>));
    } on DioException catch (exception) {
      return Left(mapDioException(exception));
    } on TypeError {
      return const Left(
        Failure(FailureType.unknown, 'Received an unexpected response.'),
      );
    }
  }

  /// Searches every article (all languages) with `/v2/everything`.
  Future<Either<Failure, NewsModel>> searchNews({
    required String query,
    required SearchSortBy sortBy,
    required int page,
    required int pageSize,
  }) async {
    try {
      final response = await _apiClient.getData(
        endPointPath: EndPoints.everything,
        queryParameters: {
          'q': query,
          'searchIn': 'title,description',
          'sortBy': sortBy.apiValue,
          'page': page,
          'pageSize': pageSize,
        },
      );
      return Right(NewsModel.fromJson(response.data as Map<String, dynamic>));
    } on DioException catch (exception) {
      return Left(mapDioException(exception));
    } on TypeError {
      return const Left(
        Failure(FailureType.unknown, 'Received an unexpected response.'),
      );
    }
  }
}
