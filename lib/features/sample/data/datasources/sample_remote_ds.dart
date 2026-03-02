import '../../../../app/core/errors/app_exception.dart';
import '../../../../app/core/network/dio_client.dart';
import '../../../../app/core/network/endpoints.dart';
import '../../../../app/core/utils/logger.dart';
import '../models/sample_dto.dart';

/// Remote data source for Sample feature
abstract class SampleRemoteDataSource {
  Future<SampleDto> getSample();
}

class SampleRemoteDataSourceImpl implements SampleRemoteDataSource {
  SampleRemoteDataSourceImpl(this._dioClient);
  // ignore: unused_field
  final DioClient _dioClient;

  @override
  Future<SampleDto> getSample() async {
    try {
      AppLogger.info('Fetching sample data from ${Endpoints.health}');

      // For demonstration, we'll use a mock response
      // In a real app, uncomment the following to make actual API call:
      // final response = await _dioClient.get(Endpoints.health);
      // return SampleDto.fromJson(response.data);

      // Mock response for demonstration
      await Future<void>.delayed(const Duration(seconds: 1));

      final mockData = {
        'id': '1',
        'title': 'Sample Item',
        'description': 'This is a sample item from the API',
        'created_at': DateTime.now().toIso8601String(),
      };

      AppLogger.info('Sample data fetched successfully');
      return SampleDto.fromJson(mockData);
    } catch (e) {
      AppLogger.error('Failed to fetch sample data', e);

      if (e is AppException) {
        rethrow;
      }

      throw ServerException(
        message: 'Failed to fetch sample data: ${e.toString()}',
      );
    }
  }
}
