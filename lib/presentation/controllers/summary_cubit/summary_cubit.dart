import 'package:flutter_bloc/flutter_bloc.dart';
import 'summary_state.dart';
import '../../../domain/entity/news_entity/news_entity.dart';
import '../../../domain/use_case/ai_use_case/summarize_article_use_case.dart';

class SummaryCubit extends Cubit<SummaryState> {
  SummaryCubit(this._summarizeArticle) : super(const SummaryState());

  final SummarizeArticleUseCase _summarizeArticle;

  Future<void> summarize(
      NewsEntity article, {
        required String languageName,
      }) async {
    if (state.status == SummaryStatus.loading) return;
    emit(const SummaryState(status: SummaryStatus.loading));

    final result = await _summarizeArticle(
      article: article,
      languageName: languageName,
    );
    if (isClosed) return;

    result.fold(
          (failure) => emit(
        SummaryState(status: SummaryStatus.failure, failure: failure),
      ),
          (summary) => emit(
        SummaryState(status: SummaryStatus.success, summary: summary),
      ),
    );
  }
}