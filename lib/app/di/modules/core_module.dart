import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/network/dio_client.dart';
import '../../core/network/interceptors/auth_interceptor.dart';
import '../../core/network/network_info.dart';
import '../../core/storage/prefs_storage.dart';
import '../../core/storage/secure_storage.dart';
import '../../router/app_router.dart';

/// Core module for registering core dependencies
class CoreModule {
  static Future<void> register(GetIt getIt) async {
    // Storage
    final sharedPreferences = await SharedPreferences.getInstance();
    getIt.registerLazySingleton(() => sharedPreferences);
    getIt.registerLazySingleton(() => const FlutterSecureStorage());

    getIt.registerLazySingleton(
      () => SecureStorage(getIt<FlutterSecureStorage>()),
    );
    getIt.registerLazySingleton(() => PrefsStorage(getIt<SharedPreferences>()));

    // Network
    getIt.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl());
    getIt.registerLazySingleton(() => AuthInterceptor(getIt<SecureStorage>()));
    getIt.registerLazySingleton(
      () => DioClient(authInterceptor: getIt<AuthInterceptor>()),
    );

    // Router
    getIt.registerLazySingleton(() => AppRouter());
  }
}
