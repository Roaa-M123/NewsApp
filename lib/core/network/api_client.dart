import 'package:dio/dio.dart';

abstract class ApiClient {

  Future<Response<dynamic>> getData({
    required String endPointPath,
    Map<String, dynamic>? queryParameters,
  });

  Future<Response<dynamic>> postData({
    required String endPointPath,
    required Map<String, dynamic> data,
  });
}