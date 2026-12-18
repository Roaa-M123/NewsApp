import 'package:dartz/dartz.dart';

import '../../../core/error/failure.dart';
import '../../../domain/base_repository/ai_base_repository/ai_base_repository.dart';
import '../../data_source/remote_data_source/ai_data_source.dart';

class AiRepository implements AiBaseRepository {
  final AiDataSource aiDataSource;

  const AiRepository({required this.aiDataSource});

  @override
  Future<Either<Failure, String>> summarize({
    required String articleText,
    required String languageName,
  }) {
    return aiDataSource.summarize(
      articleText: articleText,
      languageName: languageName,
    );
  }
}