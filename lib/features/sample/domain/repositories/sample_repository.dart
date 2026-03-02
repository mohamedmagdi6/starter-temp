import '../../../../app/core/utils/result.dart';
import '../entities/sample_entity.dart';

/// Repository interface for Sample feature
/// Defines contract for data operations
abstract class SampleRepository {
  Future<Result<SampleEntity>> getSample();
}
