import 'package:flutter/material.dart';

import '../../../core/utils/breakpoints.dart';
import '../../../domain/entity/news_entity/news_entity.dart';
import 'news_item.dart';

/// A single column of cards on phones and a grid on wide screens.
class NewsListView extends StatelessWidget {
  const NewsListView({
    super.key,
    required this.articles,
    this.controller,
    this.footer,
    this.showFavorite = false,
  });

  final List<NewsEntity> articles;
  final ScrollController? controller;
  final Widget? footer;

  /// Shows a heart on every card (used by the search results).
  final bool showFavorite;

  @override
  Widget build(BuildContext context) {
    final textScale = MediaQuery.textScalerOf(context).scale(1);

    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= Breakpoints.grid;
        return CustomScrollView(
          controller: controller,
          physics: const AlwaysScrollableScrollPhysics(),
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.all(16),
              sliver: isWide
                  ? SliverGrid.builder(
                      gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                        maxCrossAxisExtent: 420,
                        mainAxisExtent: 200 + 160 * textScale,
                        crossAxisSpacing: 16,
                        mainAxisSpacing: 16,
                      ),
                      itemCount: articles.length,
                      itemBuilder: (context, index) =>
                          NewsItem(
                            article: articles[index],
                            fillHeight: true,
                            showFavorite: showFavorite,
                          ),
                    )
                  : SliverList.separated(
                      itemCount: articles.length,
                      itemBuilder: (context, index) =>
                          NewsItem(
                            article: articles[index],
                            showFavorite: showFavorite,
                          ),
                      separatorBuilder: (context, index) =>
                          const SizedBox(height: 16),
                    ),
            ),
            if (footer != null) SliverToBoxAdapter(child: footer),
          ],
        );
      },
    );
  }
}
