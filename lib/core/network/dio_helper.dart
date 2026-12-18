import 'package:dio/dio.dart';

import 'api_client.dart';

class DioHelper implements ApiClient {
  final Dio _dio;

  DioHelper({
    required String baseUrl,
    Map<String, String> headers = const {},
    Duration receiveTimeout = const Duration(seconds: 30),
  }) : _dio = Dio(
    BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: receiveTimeout,
      headers: headers,
    ),
  );

  @override
  Future<Response<dynamic>> getData({
    required String endPointPath,
    Map<String, dynamic>? queryParameters,
  }) {
    return _dio.get(endPointPath, queryParameters: queryParameters);
  }

  @override
  Future<Response<dynamic>> postData({
    required String endPointPath,
    required Map<String, dynamic> data,
  }) {
    return _dio.post(endPointPath, data: data);
  }
}