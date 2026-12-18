import 'dart:io';

import 'package:dio/dio.dart';

import '../error/failure.dart';

/// Turns a [DioException] into a [Failure] the rest of the app understands.
Failure mapDioException(DioException exception) {
  switch (exception.type) {
    case DioExceptionType.connectionTimeout:
    case DioExceptionType.sendTimeout:
    case DioExceptionType.receiveTimeout:
    case DioExceptionType.transformTimeout:
      return const Failure(
        FailureType.timeout,
        'The request timed out. Please try again.',
      );
    case DioExceptionType.connectionError:
      return const Failure(
        FailureType.noConnection,
        'No internet connection. Check your network and try again.',
      );
    case DioExceptionType.badResponse:
      return _failureFromResponse(exception.response);
    case DioExceptionType.badCertificate:
    case DioExceptionType.cancel:
    case DioExceptionType.unknown:
      if (exception.error is SocketException) {
        return const Failure(
          FailureType.noConnection,
          'No internet connection. Check your network and try again.',
        );
      }
      return const Failure(
        FailureType.unknown,
        'Something went wrong. Please try again.',
      );
  }
}

Failure _failureFromResponse(Response<dynamic>? response) {
  final statusCode = response?.statusCode;
  final body = response?.data;
  final apiCode = body is Map<String, dynamic> ? body['code'] : null;
  final apiMessage = body is Map<String, dynamic> ? body['message'] : null;

  if (apiCode == 'maximumResultsReached') {
    return const Failure(
      FailureType.maxResultsReached,
      'You have reached the maximum number of results for your plan.',
    );
  }
  if (statusCode == 401 || statusCode == 403) {
    return const Failure(
      FailureType.unauthorized,
      'The API key is missing or invalid.',
    );
  }
  if (statusCode == 429) {
    return const Failure(
      FailureType.rateLimited,
      'Too many requests. Please wait a moment and try again.',
    );
  }
  return Failure(
    FailureType.server,
    apiMessage is String && apiMessage.isNotEmpty
        ? apiMessage
        : 'Server error${statusCode != null ? ' ($statusCode)' : ''}. Please try again later.',
  );
}