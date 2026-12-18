
enum SearchSortBy {
  /// Articles closest to the search words first.
  relevancy('relevancy'),

  /// Newest articles first (the `publishedAt` filter).
  publishedAt('publishedAt'),

  /// Articles from the most popular sources first.
  popularity('popularity');

  const SearchSortBy(this.apiValue);

  final String apiValue;
}
