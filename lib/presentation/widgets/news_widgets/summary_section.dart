import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/localization/helpers/l10n_extensions.dart';
import '../../../core/localization/l10n/app_localizations.dart';
import '../../../domain/entity/news_entity/news_entity.dart';
import '../../controllers/summary_cubit/summary_cubit.dart';
import '../../controllers/summary_cubit/summary_state.dart';

class SummarySection extends StatelessWidget {
  const SummarySection({super.key, required this.article});

  final NewsEntity article;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final languageName =
    Localizations.localeOf(context).languageCode == 'ar' ? 'Arabic' : 'English';

    return BlocBuilder<SummaryCubit, SummaryState>(
      builder: (context, state) {
        switch (state.status) {
          case SummaryStatus.loading:
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: CircularProgressIndicator(),
              ),
            );
          case SummaryStatus.success:
            return Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.auto_awesome, color: theme.colorScheme.primary),
                        const SizedBox(width: 8),
                        Text(l10n.aiSummary, style: theme.textTheme.titleMedium),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(state.summary!, style: theme.textTheme.bodyLarge),
                  ],
                ),
              ),
            );
          case SummaryStatus.initial:
          case SummaryStatus.failure:
            return Column(
              children: [
                if (state.failure != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Text(
                      state.failure!.localizedMessage(l10n),
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.error,
                      ),
                    ),
                  ),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () => context
                        .read<SummaryCubit>()
                        .summarize(article, languageName: languageName),
                    icon: const Icon(Icons.auto_awesome),
                    label: Text(l10n.summarize),
                  ),
                ),
              ],
            );
        }
      },
    );
  }
}