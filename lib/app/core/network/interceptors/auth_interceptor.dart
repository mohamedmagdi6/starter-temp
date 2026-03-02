import 'package:dio/dio.dart';
import '../../storage/secure_storage.dart';
import '../../utils/logger.dart';

/// Interceptor to add authentication token to requests
class AuthInterceptor extends Interceptor {

  AuthInterceptor(this._secureStorage);
  final SecureStorage _secureStorage;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    try {
      final token = await _secureStorage.getAuthToken();

      if (token != null) {
        options.headers['Authorization'] = 'Bearer $token';
        AppLogger.debug('Auth token added to request: ${options.path}');
      }
    } catch (e) {
      AppLogger.error('Failed to add auth token', e);
    }

    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (err.response?.statusCode == 401) {
      AppLogger.warning('Unauthorized request: ${err.requestOptions.path}');
      // TODO: Implement token refresh logic here if needed
    }

    handler.next(err);
  }
}
