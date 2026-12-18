import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/app_router/screens_name.dart';
import '../../../core/localization/l10n/app_localizations.dart';

/// App bar button that opens the search page.
class SearchButton extends StatelessWidget {
  const SearchButton({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: AppLocalizations.of(context)!.search,
      icon: const Icon(Icons.search),
      onPressed: () => context.push(ScreensName.searchScreen),
    );
  }
}
