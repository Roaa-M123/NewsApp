import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/app_router/screens_name.dart';
import '../../../core/utils/date_formatter.dart';
import '../../../domain/entity/news_entity/news_entity.dart';
import 'article_image.dart';
import 'favorite_button.dart';

/// One article card. Tapping it opens the details screen and passes the
/// article to it through go_router's `extra`.
class NewsItem extends StatelessWidget {
  const NewsItem({
    super.key,
    required this.article,
    this.fillHeight = false,
    this.showFavorite = false,
  });

  final NewsEntity article;

  /// In a grid the card has a fixed height, so the image takes the free space.
  final bool fillHeight;

  /// Puts a heart on the image so the article can be saved from the list.
  final bool showFavorite;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final url = article.url;
    final picture = ArticleImage(imageUrl: article.urlToImage);
    // The shared tag lets the image fly to the details screen.
    final image = url == null ? picture : Hero(tag: url, child: picture);

    // The heart sits on top of the image, outside the Hero.
    final media = showFavorite
        ? Stack(
            fit: StackFit.expand,
            children: [
              image,
              PositionedDirectional(
                top: 6,
                end: 6,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: colors.surface.withValues(alpha: 0.75),
                    shape: BoxShape.circle,
                  ),
                  child: FavoriteButton(article: article),
                ),
              ),
            ],
          )
        : image;

    return Card(
      color: colors.primaryContainer,
      child: InkWell(
        onTap: () =>
            context.push(ScreensName.articleDetailsScreen, extra: article),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (fillHeight)
              Expanded(child: media)
            else
              AspectRatio(aspectRatio: 16 / 9, child: media),
            _NewsItemText(article: article),
          ],
        ),
      ),
    );
  }
}

class _NewsItemText extends StatelessWidget {
  const _NewsItemText({required this.article});

  final NewsEntity article;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final onCard = theme.colorScheme.onPrimaryContainer;

    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            article.title ?? '',
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.titleMedium?.copyWith(color: onCard),
          ),
          const SizedBox(height: 4),
          Text(
            article.description ?? '',
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodyMedium?.copyWith(color: onCard),
          ),
          const SizedBox(height: 8),
          Text(
            formatPublishedDate(
              article.publishedAt,
              locale: Localizations.localeOf(context).languageCode,
            ),
            style: theme.textTheme.labelSmall?.copyWith(
              color: onCard.withValues(alpha: 0.7),
            ),
          ),
        ],
      ),
    );
  }
}
