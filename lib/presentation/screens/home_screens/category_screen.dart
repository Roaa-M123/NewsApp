import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/error/failure.dart';
import '../../../core/localization/helpers/l10n_extensions.dart';
import '../../../core/localization/l10n/app_localizations.dart';
import '../../../domain/entity/news_entity/news_category.dart';
import '../../controllers/news_cubit/news_cubit.dart';
import '../../widgets/news_widgets/home_app_bar_actions.dart';
import '../../widgets/news_widgets/news_list_footer.dart';
import '../../widgets/news_widgets/news_list_view.dart';
import '../../widgets/news_widgets/news_shimmer_list.dart';
import '../../widgets/shared_widgets/empty_view.dart';
import '../../widgets/shared_widgets/error_retry_view.dart';


class NewsCategoryScreen extends StatefulWidget {
  const NewsCategoryScreen({super.key, required this.category});

  final NewsCategory category;

  @override
  State<NewsCategoryScreen> createState() => _NewsCategoryScreenState();
}

class _NewsCategoryScreenState extends State<NewsCategoryScreen> {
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
    super.dispose();
  }

  void _onScroll() {
    final position = _scrollController.position;
    if (position.pixels >= position.maxScrollExtent - 300) {
      context.read<NewsCubit>().loadMore();
    }
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<NewsCubit>();
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: FittedBox(
          fit: BoxFit.scaleDown,
          alignment: AlignmentDirectional.centerStart,
          child: Text(widget.category.localizedTitle(l10n)),
        ),
        actions: const [HomeAppBarActions()],
      ),
      body: BlocBuilder<NewsCubit, NewsState>(
        builder: (context, state) {
          switch (state.status) {
            case NewsStatus.loading:
              return const NewsShimmerList();
            case NewsStatus.failure:
              final failure = state.failure!;
              return ErrorRetryView(
                message: failure.localizedMessage(l10n),
                icon: failure.type == FailureType.noConnection
                    ? Icons.wifi_off
                    : Icons.error_outline,
                onRetry: cubit.loadFirstPage,
              );
            case NewsStatus.success:
              if (state.articles.isEmpty) {
                return EmptyView(
                  message: l10n.noHeadlines,
                  icon: Icons.newspaper,
                );
              }
              return RefreshIndicator(
                onRefresh: cubit.refresh,
                child: NewsListView(
                  articles: state.articles,
                  controller: _scrollController,
                  footer: NewsListFooter(
                    isLoadingMore: state.isLoadingMore,
                    failure: state.loadMoreFailure,
                    hasReachedMax: state.hasReachedMax,
                    onRetry: cubit.loadMore,
                  ),
                ),
              );
          }
        },
      ),
    );
  }
}
