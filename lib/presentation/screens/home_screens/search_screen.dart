import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/error/failure.dart';
import '../../../core/localization/helpers/l10n_extensions.dart';
import '../../../core/localization/l10n/app_localizations.dart';
import '../../controllers/search_cubit/search_cubit.dart';
import '../../widgets/news_widgets/news_list_footer.dart';
import '../../widgets/news_widgets/news_list_view.dart';
import '../../widgets/news_widgets/news_shimmer_list.dart';
import '../../widgets/news_widgets/search_animation.dart';
import '../../widgets/news_widgets/search_sort_button.dart';
import '../../widgets/shared_widgets/empty_view.dart';
import '../../widgets/shared_widgets/error_retry_view.dart';


class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _textController = TextEditingController();
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    _textController.dispose();
    super.dispose();
  }

  void _onScroll() {
    final position = _scrollController.position;
    if (position.pixels >= position.maxScrollExtent - 300) {
      context.read<SearchCubit>().loadMore();
    }
  }

  void _clear() {
    _textController.clear();
    context.read<SearchCubit>().onQueryChanged('');
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SearchCubit>();
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: TextField(
          controller: _textController,
          autofocus: true,
          textInputAction: TextInputAction.search,
          onChanged: cubit.onQueryChanged,
          onSubmitted: cubit.searchNow,
          decoration: InputDecoration(
            hintText: l10n.searchHint,
            border: InputBorder.none,
            enabledBorder: InputBorder.none,
            focusedBorder: InputBorder.none,
            filled: false,
          ),
        ),
        actions: [

          ValueListenableBuilder<TextEditingValue>(
            valueListenable: _textController,
            builder: (context, value, _) => value.text.isEmpty
                ? const SizedBox.shrink()
                : IconButton(
                    tooltip: l10n.clearSearch,
                    icon: const Icon(Icons.close),
                    onPressed: _clear,
                  ),
          ),
          BlocBuilder<SearchCubit, SearchState>(
            buildWhen: (previous, current) =>
                previous.sortBy != current.sortBy,
            builder: (context, state) => SearchSortButton(
              selected: state.sortBy,
              onSelected: cubit.setSortBy,
            ),
          ),
        ],
      ),
      body: BlocBuilder<SearchCubit, SearchState>(
        builder: (context, state) {
          switch (state.status) {
            case SearchStatus.initial:
              return EmptyView(
                message: l10n.searchPrompt,
                lottie: const SearchAnimation(),
              );
            case SearchStatus.loading:
              return const NewsShimmerList();
            case SearchStatus.failure:
              final failure = state.failure!;
              return ErrorRetryView(
                message: failure.localizedMessage(l10n),
                icon: failure.type == FailureType.noConnection
                    ? Icons.wifi_off
                    : Icons.error_outline,
                onRetry: cubit.retry,
              );
            case SearchStatus.success:
              if (state.articles.isEmpty) {

                return EmptyView(
                  message: l10n.noSearchResults,
                  lottie: const SearchAnimation(),
                );
              }
              return NewsListView(
                articles: state.articles,
                controller: _scrollController,
                showFavorite: true,
                footer: NewsListFooter(
                  isLoadingMore: state.isLoadingMore,
                  failure: state.loadMoreFailure,
                  hasReachedMax: state.hasReachedMax,
                  onRetry: cubit.loadMore,
                ),
              );
          }
        },
      ),
    );
  }
}
