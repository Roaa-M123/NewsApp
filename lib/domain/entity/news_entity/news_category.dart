enum NewsCategory {
  general('general', 'General'),
  business('business', 'Business'),
  technology('technology', 'Technology');

  const NewsCategory(this.apiValue, this.title);

  /// Value sent in the `category` query parameter of the API.
  final String apiValue;
  final String title;
}
