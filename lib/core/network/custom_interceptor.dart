import 'dart:convert';
import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class CustomInterceptors extends InterceptorsWrapper {
  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    options.queryParameters["key"] = dotenv.get("API_KEY");
    var data = options.data ?? {};

    log(
      '🚀 YouTube Data Request: ${options.uri}, Query Parameters: ${jsonEncode(options.queryParameters)}, Data: ${jsonEncode(data)}',
    );
    return handler.next(options.copyWith(data: data));
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    log(
      '❌ YouTube Data Request Error: ${err.response?.realUri} Error: ${err.error}, Message: ${err.response?.statusMessage}, Status Code: ${err.response?.statusCode}',
    );
    return handler.next(err);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    final data = response.data;
    if (data is Map) {
      data.putIfAbsent('status_code', () => response.statusCode);
      response.data = data;
    }

    log(
      '✅ YouTube Data Response: ${response.realUri}, Data: ${jsonEncode(response.data)}',
    );
    return handler.next(response);
  }
}
