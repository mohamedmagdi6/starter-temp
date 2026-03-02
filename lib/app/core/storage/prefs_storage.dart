import 'package:shared_preferences/shared_preferences.dart';
import '../constants/app_constants.dart';
import '../utils/logger.dart';

/// Wrapper for SharedPreferences operations
/// Used for non-sensitive data
class PrefsStorage {

  PrefsStorage(this._prefs);
  final SharedPreferences _prefs;

  /// Save user ID
  Future<bool> saveUserId(String userId) async {
    try {
      final result = await _prefs.setString(AppConstants.keyUserId, userId);
      AppLogger.debug('User ID saved: $userId');
      return result;
    } catch (e) {
      AppLogger.error('Failed to save user ID', e);
      return false;
    }
  }

  /// Get user ID
  String? getUserId() {
    try {
      return _prefs.getString(AppConstants.keyUserId);
    } catch (e) {
      AppLogger.error('Failed to get user ID', e);
      return null;
    }
  }

  /// Save theme mode
  Future<bool> saveThemeMode(String mode) async {
    try {
      return await _prefs.setString(AppConstants.keyThemeMode, mode);
    } catch (e) {
      AppLogger.error('Failed to save theme mode', e);
      return false;
    }
  }

  /// Get theme mode
  String? getThemeMode() {
    try {
      return _prefs.getString(AppConstants.keyThemeMode);
    } catch (e) {
      AppLogger.error('Failed to get theme mode', e);
      return null;
    }
  }

  /// Save language
  Future<bool> saveLanguage(String language) async {
    try {
      return await _prefs.setString(AppConstants.keyLanguage, language);
    } catch (e) {
      AppLogger.error('Failed to save language', e);
      return false;
    }
  }

  /// Get language
  String? getLanguage() {
    try {
      return _prefs.getString(AppConstants.keyLanguage);
    } catch (e) {
      AppLogger.error('Failed to get language', e);
      return null;
    }
  }

  /// Generic string operations
  Future<bool> setString(String key, String value) async {
    try {
      return await _prefs.setString(key, value);
    } catch (e) {
      AppLogger.error('Failed to set string: $key', e);
      return false;
    }
  }

  String? getString(String key) {
    try {
      return _prefs.getString(key);
    } catch (e) {
      AppLogger.error('Failed to get string: $key', e);
      return null;
    }
  }

  /// Generic int operations
  Future<bool> setInt(String key, int value) async {
    try {
      return await _prefs.setInt(key, value);
    } catch (e) {
      AppLogger.error('Failed to set int: $key', e);
      return false;
    }
  }

  int? getInt(String key) {
    try {
      return _prefs.getInt(key);
    } catch (e) {
      AppLogger.error('Failed to get int: $key', e);
      return null;
    }
  }

  /// Generic bool operations
  Future<bool> setBool(String key, bool value) async {
    try {
      return await _prefs.setBool(key, value);
    } catch (e) {
      AppLogger.error('Failed to set bool: $key', e);
      return false;
    }
  }

  bool? getBool(String key) {
    try {
      return _prefs.getBool(key);
    } catch (e) {
      AppLogger.error('Failed to get bool: $key', e);
      return null;
    }
  }

  /// Remove a key
  Future<bool> remove(String key) async {
    try {
      return await _prefs.remove(key);
    } catch (e) {
      AppLogger.error('Failed to remove key: $key', e);
      return false;
    }
  }

  /// Clear all preferences
  Future<bool> clear() async {
    try {
      final result = await _prefs.clear();
      AppLogger.debug('All preferences cleared');
      return result;
    } catch (e) {
      AppLogger.error('Failed to clear preferences', e);
      return false;
    }
  }
}
