/// Network connectivity information
/// Can be extended with connectivity_plus package if needed
abstract class NetworkInfo {
  Future<bool> get isConnected;
}

/// Basic implementation of NetworkInfo
/// Returns true by default - extend with connectivity_plus for real checks
class NetworkInfoImpl implements NetworkInfo {
  @override
  Future<bool> get isConnected async {
    // TODO: Implement with connectivity_plus if needed
    // For now, assume connected and let Dio handle network errors
    return true;
  }
}
