
import '../../../core/error/failure.dart';

enum SummaryStatus { initial, loading, success, failure }

class SummaryState {
  final SummaryStatus status;
  final String? summary;
  final Failure? failure;

  const SummaryState({
    this.status = SummaryStatus.initial,
    this.summary,
    this.failure,
  });
}
