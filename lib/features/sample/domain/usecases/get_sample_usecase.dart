import '../../../../app/core/utils/logger.dart';
import '../../../../app/core/utils/result.dart';
import '../entities/sample_entity.dart';
import '../repositories/sample_repository.dart';

/// Use case for getting sample data
/// Encapsulates business logic for this specific operation
class GetSampleUseCase {

  GetSampleUseCase(this._repository);
  final SampleRepository _repository;

  Future<Result<SampleEntity>> call() async {
    AppLogger.debug('UseCase: Getting sample');
    return _repository.getSample();
  }
}
