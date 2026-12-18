import 'package:dartz/dartz.dart';

import '../../../core/error/failure.dart';
import '../../entity/news_entity/news_entity.dart';
import '../../base_repository/ai_base_repository/ai_base_repository.dart';

class SummarizeArticleUseCase {
  final AiBaseRepository aiBaseRepository;

  const SummarizeArticleUseCase({required this.aiBaseRepository});

  /// Builds the text sent to the AI from the parts of the article that exist.
  Future<Either<Failure, String>> call({
    required NewsEntity article,
    required String languageName,
  }) {
    final text = [
      article.title,
      article.description,
      article.content,
    ].whereType<String>().where((part) => part.isNotEmpty).join('\n\n');

    return aiBaseRepository.summarize(
      articleText: text,
      languageName: languageName,
    );
  }
}
