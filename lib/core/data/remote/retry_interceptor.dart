import 'dart:async';

import 'package:dio/dio.dart';
import 'package:dio_smart_retry/dio_smart_retry.dart';
import 'package:flutter/foundation.dart';

RetryInterceptor retryInterceptor(Dio dio) => RetryInterceptor(
  dio: dio,
  logPrint: (log) => debugPrint(log),
  retries: 4,
  retryDelays: const [
    Duration(seconds: 1),
    Duration(seconds: 3),
    Duration(seconds: 5),
    Duration(seconds: 10),
  ],
  retryEvaluator: _CustomRetryEvaluator({
    status408RequestTimeout,
    status429TooManyRequests,
    status500InternalServerError,
  }).evaluate,
);

class _CustomRetryEvaluator {
  _CustomRetryEvaluator(this._retryAbleStatuses);

  final Set<int> _retryAbleStatuses;

  FutureOr<bool> evaluate(DioException error, int attempt) {
    bool shouldRetry;

    if (error.type == DioExceptionType.badResponse) {
      final statusCode = error.response?.statusCode;
      if (statusCode != null) {
        shouldRetry = isRetryAble(statusCode);
      } else {
        shouldRetry = true;
      }
    } else if (error.type == DioExceptionType.connectionError) {
      shouldRetry = true;
    } else {
      shouldRetry =
          error.type != DioExceptionType.cancel &&
          error.error is! FormatException;
    }

    return shouldRetry;
  }

  bool isRetryAble(int statusCode) => _retryAbleStatuses.contains(statusCode);
}
