import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:logger/logger.dart';

class LoggerInterceptor extends Interceptor {
  final Logger _logger = Logger(
    printer: PrettyPrinter(
      methodCount: 0,
      colors: true,
      printEmojis: true,
    ),
  );

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) {
    try {
      // Set default headers
      options.headers['Content-Type'] = 'application/json';

      final requestPath = '${options.baseUrl}${options.path}';
      _logger.i(
        '${options.method} REQUEST → $requestPath\n'
        'Query: ${options.queryParameters}\n'
        'Data: ${options.data}',
      );
    } catch (e) {
      debugPrint('Request interceptor error: $e');
    }

    handler.next(options);
  }

  @override
  void onResponse(
    Response response,
    ResponseInterceptorHandler handler,
  ) {
    _logger.d(
      'RESPONSE [${response.statusCode}] → ${response.requestOptions.uri}\n'
      'Data: ${response.data}',
    );

    handler.next(response);
  }

  @override
  void onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) {
    _logger.e(
      'ERROR [${err.response?.statusCode}] → ${err.requestOptions.uri}\n'
      'Message: ${err.message}',
    );

    // 🔴 Server errors (5xx)
    if (err.response?.statusCode != null &&
        err.response!.statusCode! >= 500) {
      return handler.reject(
        DioException(
          requestOptions: err.requestOptions,
          error: 'Service unavailable. Please try again later.',
          type: DioExceptionType.badResponse,
        ),
      );
    }

    handler.next(err);
  }
}
