import 'env.dart';

/// Predefined environment configurations for each flavor
class Flavors {
  static const Env dev = Env(
    baseUrl: 'https://api-dev.example.com',
    enableLogs: true,
    flavorName: 'Development',
  );

  static const Env staging = Env(
    baseUrl: 'https://api-staging.example.com',
    enableLogs: true,
    flavorName: 'Staging',
  );

  static const Env prod = Env(
    baseUrl: 'https://api.example.com',
    enableLogs: false,
    flavorName: 'Production',
  );
}
