part of 'search_cubit.dart';

/// initial: nothing typed yet. success with an empty list: no results.
enum SearchStatus { initial, loading, success, failure }

class SearchState {
  final SearchStatus status;

  /// The text that was searched (what the user typed, trimmed).
  final String query;
  final SearchSortBy sortBy;
  final List<NewsEntity> articles;
  final int page;
  final bool hasReachedMax;
  final bool isLoadingMore;

  /// Set when the first page could not be loaded.
  final Failure? failure;

  /// Set when loading a next page failed; the list stays visible.
  final Failure? loadMoreFailure;

  const SearchState({
    this.status = SearchStatus.initial,
    this.query = '',
    this.sortBy = SearchSortBy.relevancy,
    this.articles = const [],
    this.page = 0,
    this.hasReachedMax = false,
    this.isLoadingMore = false,
    this.failure,
    this.loadMoreFailure,
  });

  SearchState copyWith({
    SearchSortBy? sortBy,
    List<NewsEntity>? articles,
    int? page,
    bool? hasReachedMax,
    bool? isLoadingMore,
    Failure? loadMoreFailure,
    bool clearLoadMoreFailure = false,
  }) {
    return SearchState(
      status: status,
      query: query,
      sortBy: sortBy ?? this.sortBy,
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
