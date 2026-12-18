import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../core/app_router/screens_name.dart';
import '../../../core/localization/l10n/app_localizations.dart';
import '../../../core/service_locator/service_locator.dart';
import '../../../core/utils/date_formatter.dart';
import '../../../domain/entity/news_entity/news_entity.dart';
import '../../controllers/summary_cubit/summary_cubit.dart';
import '../../widgets/news_widgets/article_image.dart';
import '../../widgets/news_widgets/favorite_button.dart';
import '../../widgets/news_widgets/summary_section.dart';

/// Receives  article from the list through go_router's `extra`.
class ArticleDetailsScreen extends StatelessWidget {
  const ArticleDetailsScreen({super.key, required this.article});

  final NewsEntity article;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final url = article.url;
    final image = ArticleImage(imageUrl: article.urlToImage);

    return Scaffold(
      appBar: AppBar(
        title: Text(article.sourceName ?? l10n.articleFallbackTitle),
        actions: [FavoriteButton(article: article)],
      ),
      body: SingleChildScrollView(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 700),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: AspectRatio(
                      aspectRatio: 16 / 9,
                      child: url == null ? image : Hero(tag: url, child: image),
                    ),
                  ),
                  const SizedBox(height: 16),
                  _ArticleTexts(article: article),
                  const SizedBox(height: 24),
                  BlocProvider(
                    create: (_) => getIt<SummaryCubit>(),
                    child: SummarySection(article: article),
                  ),
                  if (url != null) ...[
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () =>
                            context.push(ScreensName.webViewScreen, extra: url),
                        icon: const Icon(Icons.open_in_new),
                        label: Text(l10n.readFullArticle),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ArticleTexts extends StatelessWidget {
  const _ArticleTexts({required this.article});

  final NewsEntity article;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final date = formatPublishedDate(
      article.publishedAt,
      locale: Localizations.localeOf(context).languageCode,
    );
    final details = [
      if (article.author != null && article.author!.isNotEmpty) article.author!,
      date,
    ].where((part) => part.isNotEmpty).join(' • ');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(article.title ?? '', style: theme.textTheme.titleLarge),
        const SizedBox(height: 8),
        if (details.isNotEmpty)
          Text(
            details,
            style: theme.textTheme.labelSmall?.copyWith(
              color: theme.colorScheme.outline,
            ),
          ),
        const SizedBox(height: 16),
        if (article.description != null)
          Text(article.description!, style: theme.textTheme.bodyLarge),
        if (article.content != null) ...[
          const SizedBox(height: 12),
          Text(article.content!, style: theme.textTheme.bodyMedium),
        ],
      ],
    );
  }
}
