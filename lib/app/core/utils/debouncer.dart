import 'dart:async';

/// Debouncer utility to delay execution of a function
/// Useful for search inputs, API calls, etc.
class Debouncer {

  Debouncer({this.delay = const Duration(milliseconds: 500)});
  final Duration delay;
  Timer? _timer;

  /// Execute the action after the delay
  /// Cancels previous pending actions
  void run(void Function() action) {
    _timer?.cancel();
    _timer = Timer(delay, action);
  }

  /// Cancel any pending action
  void cancel() {
    _timer?.cancel();
  }

  /// Dispose the debouncer
  void dispose() {
    _timer?.cancel();
  }
}
