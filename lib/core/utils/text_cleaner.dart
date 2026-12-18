/// Cleans text that publishers sometimes send with HTML markup, for example
/// `<ol><li>IPL 2027 Auction</li></ol>` becomes `IPL 2027 Auction`.
///
/// Returns null for null or empty-after-cleaning text, so the UI can treat it
/// as "no text".
String? cleanText(String? text) {
  if (text == null) return null;

  var result = text
  // Tags become a space so neighbouring words do not stick together.
      .replaceAll(RegExp(r'<[^>]*>'), ' ')
  // Numeric entities: &#39; and &#x27;
      .replaceAllMapped(RegExp(r'&#([xX]?)([0-9a-fA-F]+);'), (match) {
    final code = int.tryParse(
      match[2]!,
      radix: match[1]!.isEmpty ? 10 : 16,
    );
    if (code == null || code > 0x10FFFF) return match[0]!;
    return String.fromCharCode(code);
  })
  // Common named entities (decoded in one pass, so `&amp;lt;` stays `&lt;`).
      .replaceAllMapped(RegExp(r'&([a-zA-Z]+);'), (match) {
    return _namedEntities[match[1]!] ?? match[0]!;
  })
  // Spaces and tabs only, so line breaks in the text are kept.
      .replaceAll(RegExp(r'[ \t\u00A0]+'), ' ')
      .trim();

  return result.isEmpty ? null : result;
}

const Map<String, String> _namedEntities = {
  'amp': '&',
  'lt': '<',
  'gt': '>',
  'quot': '"',
  'apos': "'",
  'nbsp': ' ',
  'ndash': '\u2013',
  'mdash': '\u2014',
  'hellip': '\u2026',
  'lsquo': '\u2018',
  'rsquo': '\u2019',
  'ldquo': '\u201C',
  'rdquo': '\u201D',
};

/// Cleans the `content` field of an article, which NewsAPI scrapes from the
/// publisher's page and can contain page furniture instead of the story.
///
/// 1. Runs [cleanText] (HTML tags and entities).
/// 2. Removes the `… [+513 chars]` suffix the API adds.
/// 3. Removes known boilerplate such as cookie-banner phrases.
/// 4. Returns null when what is left does not look like real text (too short,
///    mostly digits and symbols, or many tiny lines), so the screen can show
///    the description only.
String? cleanContent(String? content) {
  var text = cleanText(content);
  if (text == null) return null;

  text = text
      .replaceAll(RegExp(r'\s*(…|\.{3})?\s*\[\+\d+\s*chars?\]\s*$'), '')
      .replaceAll(_boilerplate, ' ')
      .replaceAll(RegExp(r'[ \t\u00A0]+'), ' ')
      .trim();

  return _looksLikeArticleText(text) ? text : null;
}

/// Phrases that sit on publisher pages but are not part of the story.
final RegExp _boilerplate = RegExp(
  r'accept and continue|accept all cookies|accept cookies|cookie settings|'
  r'manage cookies|subscribe to read|sign in to continue|advertisement',
  caseSensitive: false,
);

bool _looksLikeArticleText(String text) {
  if (text.length < 60) return false;

  // Mostly digits and symbols is page furniture, not a sentence.
  final visible = text.replaceAll(RegExp(r'\s'), '');
  final letters = RegExp(r'\p{L}', unicode: true).allMatches(visible).length;
  if (letters / visible.length < 0.7) return false;

  // Many very short lines looks like a table or a menu.
  final lines = text
      .split('\n')
      .map((line) => line.trim())
      .where((line) => line.isNotEmpty)
      .toList();
  if (lines.length >= 4) {
    final total = lines.fold<int>(0, (sum, line) => sum + line.length);
    if (total / lines.length < 25) return false;
  }
  return true;
}
