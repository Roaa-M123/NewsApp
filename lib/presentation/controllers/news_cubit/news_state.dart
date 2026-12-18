part of 'news_cubit.dart';

enum NewsStatus { loading, success, failure }

class NewsState {
  final NewsStatus status;
  final List<NewsEntity> articles;
  final int page;
  final bool hasReachedMax;
  final bool isLoadingMore;

  /// Set when the first page could not be loaded.
  final Failure? failure;

  /// Set when loading a next page (or refreshing) failed; the list stays visible.
  final Failure? loadMoreFailure;

  const NewsState({
    this.status = NewsStatus.loading,
    this.articles = const [],
    this.page = 0,
    this.hasReachedMax = false,
    this.isLoadingMore = false,
    this.failure,
    this.loadMoreFailure,
  });

  NewsState copyWith({
    List<NewsEntity>? articles,
    int? page,
    bool? hasReachedMax,
    bool? isLoadingMore,
    Failure? loadMoreFailure,
    bool clearLoadMoreFailure = false,
  }) {
    return NewsState(
      status: status,
      articles: articles ?? this.articles,
      page: page ?? this.page,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      failure: failure,
      loadMoreFailure:
      clearLoadMoreFailure ? null : (loadMoreFailure ?? this.loadMoreFailure),
    );
  }
}
