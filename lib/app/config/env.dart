/// Environment configuration for different flavors
class Env {

  const Env({
    required this.baseUrl,
    required this.enableLogs,
    required this.flavorName,
  });
  final String baseUrl;
  final bool enableLogs;
  final String flavorName;

  static Env? _instance;

  static Env get instance {
    if (_instance == null) {
      throw Exception('Env not initialized. Call Env.init() first.');
    }
    return _instance!;
  }

  static void init(Env env) {
    _instance = env;
  }
}
