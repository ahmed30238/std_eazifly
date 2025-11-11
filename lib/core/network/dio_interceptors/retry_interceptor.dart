import 'dart:io';

import 'package:dio/dio.dart';
import 'package:quick_log/quick_log.dart';

import '../api_constances.dart';

class RetryInterceptor extends Interceptor {
  final Dio dio;
  final int maxRetries;
  final Duration initialDelay;
  final Duration maxDelay;
  final Logger logger = const Logger("RetryInterceptor");

  RetryInterceptor({
    required this.dio,
    this.maxRetries = NetworkConfig.maxRetries,
    this.initialDelay = NetworkConfig.retryInitialDelay,
    this.maxDelay = NetworkConfig.retryMaxDelay,
    th,
  });

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (!_shouldRetry(err)) {
      logger.warning(
        '❌ Request failed and will NOT be retried: ${err.message}',
      );
      return handler.next(err);
    }

    final attempt = err.requestOptions.extra['retry_attempt'] ?? 0;

    if (attempt >= maxRetries) {
      logger.error(
        '🚫 Max retries ($maxRetries) reached for ${err.requestOptions.path}',
      );
      return handler.next(err);
    }

    final delay = _calculateDelay(attempt);

    logger.info(
      '🔄 Retry attempt ${attempt + 1}/$maxRetries after ${delay.inSeconds}s for ${err.requestOptions.path}',
    );

    await Future.delayed(delay);

    err.requestOptions.extra['retry_attempt'] = attempt + 1;

    try {
      logger.fine(
        '📤 Retrying request: ${err.requestOptions.method} ${err.requestOptions.path}',
      );
      final response = await dio.fetch(err.requestOptions);
      logger.info('✅ Retry successful on attempt ${attempt + 1}');
      return handler.resolve(response);
    } on DioException catch (e) {
      logger.warning('⚠️ Retry attempt ${attempt + 1} failed');
      return super.onError(e, handler);
    }
  }

  bool _shouldRetry(DioException err) {
    if (err.type == DioExceptionType.cancel) {
      return false;
    }

    if (err.type == DioExceptionType.sendTimeout ||
        err.type == DioExceptionType.receiveTimeout ||
        err.type == DioExceptionType.connectionTimeout) {
      return true;
    }
    if (err.type == DioExceptionType.connectionError) {
      return true;
    }

    if (err.error is SocketException) {
      return true;
    }

    if (err.response != null) {
      final statusCode = err.response?.statusCode ?? 0;
      if (statusCode >= 500 && statusCode < 600) {
        return true;
      }
      if (statusCode == 429) {
        return true;
      }
      if (statusCode == 401) {
        return false;
      }
    }
    return false;
  }

  Duration _calculateDelay(int attempt) {
    final exponentialDelay = initialDelay * (1 << attempt);

    if (exponentialDelay > maxDelay) {
      return maxDelay;
    }

    return exponentialDelay;
  }
}
