import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/error/failure.dart';
import '../../../domain/entity/news_entity/news_entity.dart';
import '../../../domain/entity/news_entity/search_sort_by.dart';
import '../../../domain/use_case/news_use_cases/search_news_use_case.dart';
part 'search_state.dart';

class SearchCubit extends Cubit<SearchState> {
  SearchCubit(this._searchNews) : super(const SearchState());

  static const int pageSize = 20;
  static const int minQueryLength = 2;
  static const Duration debounce = Duration(milliseconds: 500);

  final SearchNewsUseCase _searchNews;
  Timer? _timer;
  int _requestId = 0;

  void onQueryChanged(String text) {
    _timer?.cancel();
    final query = text.trim();

    if (query.length < minQueryLength) {
      _requestId++;
      emit(SearchState(sortBy: state.sortBy));
      return;
    }
    if (query == state.query && state.status != SearchStatus.failure) return;

    _timer = Timer(debounce, () => _search(query));
  }

  void searchNow(String text) {
    _timer?.cancel();
    final query = text.trim();
    if (query.length >= minQueryLength) _search(query);
  }


  void setSortBy(SearchSortBy sortBy) {
    if (sortBy == state.sortBy) return;
    _timer?.cancel();
    emit(state.copyWith(sortBy: sortBy));
    if (state.query.length >= minQueryLength) _search(state.query);
  }

  void retry() => _search(state.query);

  Future<void> _search(String query) async {
    final id = ++_requestId;
    final sortBy = state.sortBy;
    emit(SearchState(
      status: SearchStatus.loading,
      query: query,
      sortBy: sortBy,
    ));

    final result = await _searchNews(
      query: query,
      sortBy: sortBy,
      page: 1,
      pageSize: pageSize,
    );
    if (isClosed || id != _requestId) return;

    result.fold(
      (failure) => emit(SearchState(
        status: SearchStatus.failure,
        query: query,
        sortBy: sortBy,
        failure: failure,
      )),
      (page) => emit(SearchState(
        status: SearchStatus.success,
        query: query,
        sortBy: sortBy,
        articles: page.articles,
        page: 1,
        hasReachedMax: page.articles.length >= page.totalResults,
      )),
    );
  }

  Future<void> loadMore() async {
    if (state.status != SearchStatus.success ||
        state.isLoadingMore ||
        state.hasReachedMax) {
      return;
    }
    final id = _requestId;
    emit(state.copyWith(isLoadingMore: true, clearLoadMoreFailure: true));

    final nextPage = state.page + 1;
    final result = await _searchNews(
      query: state.query,
      sortBy: state.sortBy,
      page: nextPage,
      pageSize: pageSize,
    );
    if (isClosed || id != _requestId) return;

    result.fold(
      (failure) {
        final reachedLimit = failure.type == FailureType.maxResultsReached;
        emit(state.copyWith(
          isLoadingMore: false,
          hasReachedMax: reachedLimit,
          loadMoreFailure: reachedLimit ? null : failure,
        ));
      },
      (page) {
        final all = [...state.articles, ...page.articles];
        emit(state.copyWith(
          isLoadingMore: false,
          articles: all,
          page: nextPage,
          hasReachedMax: page.articles.isEmpty || all.length >= page.totalResults,
        ));
      },
    );
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
