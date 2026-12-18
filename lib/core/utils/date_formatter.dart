import 'package:intl/intl.dart';

/// Turns an ISO-8601 string such as `2026-12-09T10:30:00Z` into `Dec 9, 2026`
/// (or the same date in the given [locale], e.g. `ar`).
String formatPublishedDate(String? isoDate, {String locale = 'en'}) {
  final date = DateTime.tryParse(isoDate ?? '')?.toLocal();
  if (date == null) return '';
  return DateFormat.yMMMd(locale).format(date);
}
