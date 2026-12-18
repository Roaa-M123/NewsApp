/// Turns what the user typed into the `q` value NewsAPI expects.
///
/// Typing `bitcoin crash` gives `bitcoin AND crash`, so every article has
/// BOTH words. This works for any language (Arabic, English, ...).
///
/// If the user already typed their own operators (quotes, `+`, `-`, `AND`,
/// `OR`, `NOT` or parentheses) the text is sent as it is.
String buildSearchQuery(String input) {
  final text = input.trim().replaceAll(RegExp(r'\s+'), ' ');
  if (text.isEmpty) return text;

  final hasOperators = text.contains('"') ||
      text.contains('(') ||
      RegExp(r'(^|\s)[+-]\S').hasMatch(text) ||
      RegExp(r'(^|\s)(AND|OR|NOT)(\s|$)').hasMatch(text);

  final query = hasOperators ? text : text.split(' ').join(' AND ');
  // NewsAPI accepts at most 500 characters.
  return query.length > 500 ? query.substring(0, 500) : query;
}
