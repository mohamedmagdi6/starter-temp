import 'package:get_it/get_it.dart';
import '../../features/sample/data/datasources/sample_remote_ds.dart';
import '../../features/sample/data/repositories/sample_repository_impl.dart';
import '../../features/sample/domain/repositories/sample_repository.dart';
import '../../features/sample/domain/usecases/get_sample_usecase.dart';
import '../../features/sample/presentation/cubit/sample_cubit.dart';
import 'modules/core_module.dart';

final getIt = GetIt.instance;

/// Configure all dependencies
Future<void> configureDependencies() async {
  // Register core module
  await CoreModule.register(getIt);

  // Register sample feature
  _registerSampleFeature();
}

void _registerSampleFeature() {
  // Data sources
  getIt.registerLazySingleton<SampleRemoteDataSource>(
    () => SampleRemoteDataSourceImpl(getIt()),
  );

  // Repositories
  getIt.registerLazySingleton<SampleRepository>(
    () => SampleRepositoryImpl(getIt()),
  );

  // Use cases
  getIt.registerLazySingleton(() => GetSampleUseCase(getIt()));

  // Cubits
  getIt.registerFactory(() => SampleCubit(getIt()));
}
