import 'dart:io';

import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:path_provider/path_provider.dart';
import 'package:tentwentytask/core/utils/connection_checker/connection.dart';
import 'package:tentwentytask/core/utils/network/interceptor.dart';



class DioClient {
  late final Dio dio;
  late CancelToken cancelToken;

  DioClient(String url, {bool trustSelfSigned = false})
      : dio = Dio(
          BaseOptions(
            baseUrl: url,
            headers: {
              'Accept': 'application/json; charset=utf-8',
              'Content-Type': 'application/json; charset=utf-8',
            },
            sendTimeout: const Duration(seconds: 15),
            receiveTimeout: const Duration(seconds: 30),
          ),
        ) {
    cancelToken = CancelToken();
    // Configure SSL bypass if trustSelfSigned is true
    if (trustSelfSigned) {
      // Access the underlying HttpClientAdapter to modify the SSL behavior
      (dio.httpClientAdapter as IOHttpClientAdapter).createHttpClient = () {
        final client = HttpClient()
          ..badCertificateCallback = (X509Certificate cert, String host, int port) {
            // Return true to bypass certificate validation
            return true; // Accept all certificates
          };
        return client;
      };
    }

    // Optionally, add interceptors for logging
    dio.interceptors.addAll([LoggerInterceptor()]);
  }
  void cancelAllRequests() {
    cancelToken.cancel("User logged out or request canceled manually.");
    cancelToken = CancelToken(); // Reset the token for future requests
  }

 

// GET METHOD
  Future<dynamic> get(
    String url, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    // CancelToken? cancelToken,
    ProgressCallback? onReceiveProgress,
  }) async {
    if (await ConnectivityService.isConnected()) {
      try {
        final Response response = await dio.get(
          url,
          queryParameters: queryParameters,
          options: options,
          cancelToken: cancelToken,
          onReceiveProgress: onReceiveProgress,
        );
        return response.data;
      } on DioException {
        // Handle the DioException
        rethrow;
      }
    } else {
      throw DioException(
        requestOptions: RequestOptions(path: url),
        error: 'No internet connection',
        type: DioExceptionType.connectionError,
      );
    }
  }


  
}
