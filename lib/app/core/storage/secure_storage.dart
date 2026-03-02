import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../constants/app_constants.dart';
import '../utils/logger.dart';

/// Wrapper for secure storage operations
/// Used for sensitive data like tokens
class SecureStorage {

  SecureStorage(this._storage);
  final FlutterSecureStorage _storage;

  /// Save auth token
  Future<void> saveAuthToken(String token) async {
    try {
      await _storage.write(key: AppConstants.keyAuthToken, value: token);
      AppLogger.debug('Auth token saved');
    } catch (e) {
      AppLogger.error('Failed to save auth token', e);
      rethrow;
    }
  }

  /// Get auth token
  Future<String?> getAuthToken() async {
    try {
      return await _storage.read(key: AppConstants.keyAuthToken);
    } catch (e) {
      AppLogger.error('Failed to read auth token', e);
      return null;
    }
  }

  /// Delete auth token
  Future<void> deleteAuthToken() async {
    try {
      await _storage.delete(key: AppConstants.keyAuthToken);
      AppLogger.debug('Auth token deleted');
    } catch (e) {
      AppLogger.error('Failed to delete auth token', e);
      rethrow;
    }
  }

  /// Save refresh token
  Future<void> saveRefreshToken(String token) async {
    try {
      await _storage.write(key: AppConstants.keyRefreshToken, value: token);
      AppLogger.debug('Refresh token saved');
    } catch (e) {
      AppLogger.error('Failed to save refresh token', e);
      rethrow;
    }
  }

  /// Get refresh token
  Future<String?> getRefreshToken() async {
    try {
      return await _storage.read(key: AppConstants.keyRefreshToken);
    } catch (e) {
      AppLogger.error('Failed to read refresh token', e);
      return null;
    }
  }

  /// Clear all secure storage
  Future<void> clearAll() async {
    try {
      await _storage.deleteAll();
      AppLogger.debug('All secure storage cleared');
    } catch (e) {
      AppLogger.error('Failed to clear secure storage', e);
      rethrow;
    }
  }

  /// Generic write
  Future<void> write(String key, String value) async {
    try {
      await _storage.write(key: key, value: value);
    } catch (e) {
      AppLogger.error('Failed to write to secure storage: $key', e);
      rethrow;
    }
  }

  /// Generic read
  Future<String?> read(String key) async {
    try {
      return await _storage.read(key: key);
    } catch (e) {
      AppLogger.error('Failed to read from secure storage: $key', e);
      return null;
    }
  }

  /// Generic delete
  Future<void> delete(String key) async {
    try {
      await _storage.delete(key: key);
    } catch (e) {
      AppLogger.error('Failed to delete from secure storage: $key', e);
      rethrow;
    }
  }
}
