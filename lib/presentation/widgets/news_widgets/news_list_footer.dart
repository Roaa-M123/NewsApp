import 'package:flutter/material.dart';
import '../../../core/error/failure.dart';
import '../../../core/localization/helpers/l10n_extensions.dart';
import '../../../core/localization/l10n/app_localizations.dart';

/// Bottom of a paginated list: spinner, "try again" or an end-of-list note.
class NewsListFooter extends StatelessWidget {
  const NewsListFooter({
    super.key,
    required this.isLoadingMore,
    required this.failure,
    required this.hasReachedMax,
    required this.onRetry,
  });

  final bool isLoadingMore;

  /// The error of the last "load more", if there was one.
  final Failure? failure;
  final bool hasReachedMax;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    final Widget child;
    if (isLoadingMore) {
      child = const CircularProgressIndicator();
    } else if (failure != null) {
      child = Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            failure!.localizedMessage(l10n),
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium,
          ),
          TextButton.icon(
            onPressed: onRetry,
            icon: const Icon(Icons.refresh),
            label: Text(l10n.tryAgain),
          ),
        ],
      );
    } else if (hasReachedMax) {
      child = Text(
        l10n.allCaughtUp,
        style: theme.textTheme.bodyMedium?.copyWith(
          color: theme.colorScheme.outline,
        ),
      );
    } else {
      return const SizedBox(height: 24);
    }

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
      child: Center(child: child),
    );
  }
}
