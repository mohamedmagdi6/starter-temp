import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:starter_temp/app/config/env.dart';
import 'package:starter_temp/app/config/flavors.dart';
import 'package:starter_temp/app/core/errors/failure.dart';
import 'package:starter_temp/app/core/utils/result.dart';
import 'package:starter_temp/features/sample/domain/entities/sample_entity.dart';
import 'package:starter_temp/features/sample/domain/repositories/sample_repository.dart';
import 'package:starter_temp/features/sample/domain/usecases/get_sample_usecase.dart';

class MockSampleRepository extends Mock implements SampleRepository {}

void main() {
  late GetSampleUseCase useCase;
  late MockSampleRepository mockRepository;

  setUpAll(() {
    // Initialize environment for tests
    Env.init(Flavors.dev);
  });

  setUp(() {
    mockRepository = MockSampleRepository();
    useCase = GetSampleUseCase(mockRepository);
  });

  group('GetSampleUseCase', () {
    final tSampleEntity = SampleEntity(
      id: '1',
      title: 'Test Sample',
      description: 'Test Description',
      createdAt: DateTime(2024),
    );

    test(
      'should return SampleEntity when repository call is successful',
      () async {
        // Arrange
        when(
          () => mockRepository.getSample(),
        ).thenAnswer((_) async => Success(tSampleEntity));

        // Act
        final result = await useCase();

        // Assert
        expect(result, isA<Success<SampleEntity>>());
        expect((result as Success).data, tSampleEntity);
        verify(() => mockRepository.getSample()).called(1);
        verifyNoMoreInteractions(mockRepository);
      },
    );

    test('should return Failure when repository call fails', () async {
      // Arrange
      const tFailure = NetworkFailure(message: 'Network error');
      when(
        () => mockRepository.getSample(),
      ).thenAnswer((_) async => const FailureResult(tFailure));

      // Act
      final result = await useCase();

      // Assert
      expect(result, isA<FailureResult<SampleEntity>>());
      expect((result as FailureResult).failure, tFailure);
      verify(() => mockRepository.getSample()).called(1);
      verifyNoMoreInteractions(mockRepository);
    });
  });
}
