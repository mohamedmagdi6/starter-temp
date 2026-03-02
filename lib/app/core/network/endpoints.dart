/// API endpoint constants
/// Centralized location for all API endpoints
class Endpoints {

  Endpoints._();
  // Base paths
  static const String api = '/api/v1';

  // Health check
  static const String health = '$api/health';

  // Sample endpoints (for demonstration)
  static const String sample = '$api/sample';
  static String sampleById(String id) => '$sample/$id';

  // Auth endpoints
  static const String login = '$api/auth/login';
  static const String register = '$api/auth/register';
  static const String logout = '$api/auth/logout';
  static const String refreshToken = '$api/auth/refresh';

  // User endpoints
  static const String profile = '$api/user/profile';
  static const String updateProfile = '$api/user/profile';
}
