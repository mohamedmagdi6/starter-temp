import 'package:dio/dio.dart';
import '../../../config/env.dart';
import '../../utils/logger.dart';

/// Interceptor for logging HTTP requests and responses
/// Only active when logging is enabled in environment
class AppLogInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (Env.instance.enableLogs) {
      AppLogger.info(
        '→ ${options.method} ${options.uri}\n'
        'Headers: ${options.headers}\n'
        'Body: ${options.data}',
      );
    }
    handler.next(options);
  }

  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    if (Env.instance.enableLogs) {
      AppLogger.info(
        '← ${response.statusCode} ${response.requestOptions.uri}\n'
        'Response: ${response.data}',
      );
    }
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (Env.instance.enableLogs) {
      AppLogger.error(
        '✗ ${err.requestOptions.method} ${err.requestOptions.uri}\n'
        'Error: ${err.message}\n'
        'Response: ${err.response?.data}',
        err,
      );
    }
    handler.next(err);
  }
}
