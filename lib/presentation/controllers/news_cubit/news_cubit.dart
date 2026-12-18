import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/error/failure.dart';
import '../../../domain/entity/news_entity/news_category.dart';
import '../../../domain/entity/news_entity/news_entity.dart';
import '../../../domain/use_case/news_use_cases/get_top_headlines_use_case.dart';

part 'news_state.dart';


class NewsCubit extends Cubit<NewsState> {
  NewsCubit(this._getTopHeadlines, this.category) : super(const NewsState());

  static const int pageSize = 10;

  final GetTopHeadlinesUseCase _getTopHeadlines;
  final NewsCategory category;

  /// First load (shows the loading state) or a silent pull-to-refresh.
  Future<void> loadFirstPage({bool silent = false}) async {
    if (!silent) emit(const NewsState());
    await Future.delayed(const Duration(seconds: 1));


    final result = await _getTopHeadlines(
      category: category,
      page: 1,
      pageSize: pageSize,
    );
    if (isClosed) return;

    result.fold(
          (failure) => emit(
        silent && state.articles.isNotEmpty
            ? state.copyWith(loadMoreFailure: failure)
            : NewsState(status: NewsStatus.failure, failure: failure),
      ),
          (page) => emit(
        NewsState(
          status: NewsStatus.success,
          articles: page.articles,
          page: 1,
          hasReachedMax: page.articles.length >= page.totalResults,
        ),
      ),
    );
  }

  Future<void> refresh() => loadFirstPage();
  // Future<void> refresh() => loadFirstPage(silent: true);
  Future<void> loadMore() async {
    if (state.status != NewsStatus.success ||
        state.isLoadingMore ||
        state.hasReachedMax) {
      return;
    }
    emit(state.copyWith(isLoadingMore: true, clearLoadMoreFailure: true));

    final nextPage = state.page + 1;
    final result = await _getTopHeadlines(
      category: category,
      page: nextPage,
      pageSize: pageSize,
    );
    if (isClosed) return;

    result.fold(
          (failure) {
        final reachedLimit = failure.type == FailureType.maxResultsReached;
        emit(
          state.copyWith(
            isLoadingMore: false,
            hasReachedMax: reachedLimit,
            loadMoreFailure: reachedLimit ? null : failure,
          ),
        );
      },
          (page) {
        final all = [...state.articles, ...page.articles];
        emit(
          state.copyWith(
            isLoadingMore: false,
            articles: all,
            page: nextPage,
            hasReachedMax: page.articles.isEmpty || all.length >= page.totalResults,
          ),
        );
      },
    );
  }
}
