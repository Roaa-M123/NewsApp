import 'package:dartz/dartz.dart';

import '../../../core/error/failure.dart';

abstract class AiBaseRepository {
  Future<Either<Failure, String>> summarize({
    required String articleText,
    required String languageName,
  });
}