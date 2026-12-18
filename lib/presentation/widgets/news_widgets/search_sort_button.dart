import 'package:flutter/material.dart';

import '../../../core/localization/l10n/app_localizations.dart';
import '../../../domain/entity/news_entity/search_sort_by.dart';

/// Filter button of the search page: relevance, newest (publishedAt), popular.
class SearchSortButton extends StatelessWidget {
  const SearchSortButton({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  final SearchSortBy selected;
  final ValueChanged<SearchSortBy> onSelected;

  String _label(AppLocalizations l10n, SearchSortBy sortBy) {
    switch (sortBy) {
      case SearchSortBy.relevancy:
        return l10n.sortRelevancy;
      case SearchSortBy.publishedAt:
        return l10n.sortNewest;
      case SearchSortBy.popularity:
        return l10n.sortPopularity;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).colorScheme;
    // The icon is colored when a filter other than the default is active.
    final isFiltered = selected != SearchSortBy.relevancy;

    return PopupMenuButton<SearchSortBy>(
      tooltip: l10n.sortBy,
      initialValue: selected,
      onSelected: onSelected,
      icon: Icon(
        Icons.filter_list,
        color: isFiltered ? colors.primary : null,
      ),
      itemBuilder: (context) => [
        for (final sortBy in SearchSortBy.values)
          CheckedPopupMenuItem<SearchSortBy>(
            value: sortBy,
            checked: sortBy == selected,
            child: Text(_label(l10n, sortBy)),
          ),
      ],
    );
  }
}
