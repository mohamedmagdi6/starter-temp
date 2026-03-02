import '../../../../app/core/errors/error_mapper.dart';
import '../../../../app/core/utils/logger.dart';
import '../../../../app/core/utils/result.dart';
import '../../domain/entities/sample_entity.dart';
import '../../domain/repositories/sample_repository.dart';
import '../datasources/sample_remote_ds.dart';

/// Implementation of SampleRepository
/// Handles data operations and error mapping
class SampleRepositoryImpl implements SampleRepository {

  SampleRepositoryImpl(this._remoteDataSource);
  final SampleRemoteDataSource _remoteDataSource;

  @override
  Future<Result<SampleEntity>> getSample() async {
    try {
      AppLogger.debug('Repository: Getting sample');

      final dto = await _remoteDataSource.getSample();
      final entity = dto.toEntity();

      AppLogger.debug('Repository: Sample retrieved successfully');
      return Success(entity);
    } catch (e, stackTrace) {
      AppLogger.error('Repository: Failed to get sample', e, stackTrace);
      return FailureResult(ErrorMapper.toFailure(e));
    }
  }
}
