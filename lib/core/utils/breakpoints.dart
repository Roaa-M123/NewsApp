/// Screen sizes where the layout changes. Change a number here and every
/// screen that uses it follows.
class Breakpoints {
  const Breakpoints._();

  /// Width where the news list becomes a grid (and so does its shimmer).
  static const double grid = 700;

  /// Width where the bottom bar gives way to a side navigation rail.
  static const double rail = 800;

  /// Height below which headers shrink to leave room for the form.
  static const double compactHeight = 640;
}
