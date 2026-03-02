import 'package:logger/logger.dart';
import '../../config/env.dart';

/// Centralized logging utility
/// Only logs in development/staging environments
class AppLogger {

  AppLogger._();
  AppLogger();
  static final Logger _logger = Logger(
    printer: PrettyPrinter(
      methodCount: 0,
      errorMethodCount: 5,
      lineLength: 80,
      dateTimeFormat: DateTimeFormat.onlyTimeAndSinceStart,
    ),
  );

  static bool get _shouldLog => Env.instance.enableLogs;

  static void debug(dynamic message, [dynamic error, StackTrace? stackTrace]) {
    if (_shouldLog) {
      _logger.d(message, error: error, stackTrace: stackTrace);
    }
  }

  static void info(dynamic message, [dynamic error, StackTrace? stackTrace]) {
    if (_shouldLog) {
      _logger.i(message, error: error, stackTrace: stackTrace);
    }
  }

  static void warning(
    dynamic message, [
    dynamic error,
    StackTrace? stackTrace,
  ]) {
    if (_shouldLog) {
      _logger.w(message, error: error, stackTrace: stackTrace);
    }
  }

  static void error(dynamic message, [dynamic error, StackTrace? stackTrace]) {
    if (_shouldLog) {
      _logger.e(message, error: error, stackTrace: stackTrace);
    }
  }

  static void fatal(dynamic message, [dynamic error, StackTrace? stackTrace]) {
    if (_shouldLog) {
      _logger.f(message, error: error, stackTrace: stackTrace);
    }
  }
}
