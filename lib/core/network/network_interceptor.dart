import 'dart:async';

import 'package:dio/dio.dart';

import '../constants/app_constants.dart';

/// Interceptor that handles 401 responses and provides automatic retry
/// logic for transient failures.
class NetworkInterceptor extends Interceptor {
  final Dio _dio;
  int _retryCount = 0;

  NetworkInterceptor(this._dio);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    _retryCount = 0;
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    handler.next(response);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (err.response?.statusCode == 401) {
      handler.reject(
        DioException(
          requestOptions: err.requestOptions,
          error: 'Unauthorized request.',
          type: DioExceptionType.badResponse,
          response: err.response,
        ),
      );
      return;
    }

    final bool isRetryable = _isRetryableError(err);
    if (isRetryable && _retryCount < AppConstants.maxRetryAttempts) {
      _retryCount++;

      final delay = AppConstants.retryDelay * (1 << (_retryCount - 1));
      await Future<void>.delayed(delay);

      try {
        final options = Options(
          method: err.requestOptions.method,
          headers: err.requestOptions.headers,
        );

        final response = await _dio.request<dynamic>(
          err.requestOptions.path,
          data: err.requestOptions.data,
          queryParameters: err.requestOptions.queryParameters,
          options: options,
        );

        handler.resolve(response);
        return;
      } on DioException catch (retryError) {
        handler.reject(retryError);
        return;
      }
    }

    handler.next(err);
  }

  bool _isRetryableError(DioException err) {
    switch (err.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.connectionError:
        return true;
      case DioExceptionType.badResponse:
        final statusCode = err.response?.statusCode ?? 0;
        return statusCode >= 500 || statusCode == 429;
      default:
        return false;
    }
  }
}
