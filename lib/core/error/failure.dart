enum FailureType {
  noConnection,
  timeout,
  unauthorized,
  rateLimited,
  maxResultsReached,
  server,
  unknown,
}

/// A user-facing description of what went wrong while talking to the API.
class Failure {
  final FailureType type;
  final String message;

  const Failure(this.type, this.message);
}
