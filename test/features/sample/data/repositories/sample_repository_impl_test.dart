import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:starter_temp/app/config/env.dart';
import 'package:starter_temp/app/config/flavors.dart';
import 'package:starter_temp/app/core/errors/app_exception.dart';
import 'package:starter_temp/app/core/errors/failure.dart';
import 'package:starter_temp/app/core/utils/result.dart';
import 'package:starter_temp/features/sample/data/datasources/sample_remote_ds.dart';
import 'package:starter_temp/features/sample/data/models/sample_dto.dart';
import 'package:starter_temp/features/sample/data/repositories/sample_repository_impl.dart';
import 'package:starter_temp/features/sample/domain/entities/sample_entity.dart';

class MockSampleRemoteDataSource extends Mock
    implements SampleRemoteDataSource {}

void main() {
  late SampleRepositoryImpl repository;
  late MockSampleRemoteDataSource mockRemoteDataSource;

  setUpAll(() {
    // Initialize environment for tests
    Env.init(Flavors.dev);
  });

  setUp(() {
    mockRemoteDataSource = MockSampleRemoteDataSource();
    repository = SampleRepositoryImpl(mockRemoteDataSource);
  });

  group('SampleRepositoryImpl', () {
    final tSampleDto = SampleDto(
      id: '1',
      title: 'Test Sample',
      description: 'Test Description',
      createdAt: DateTime(2024),
    );

    final tSampleEntity = tSampleDto.toEntity();

    test(
      'should return SampleEntity when remote data source call is successful',
      () async {
        // Arrange
        when(
          () => mockRemoteDataSource.getSample(),
        ).thenAnswer((_) async => tSampleDto);

        // Act
        final result = await repository.getSample();

        // Assert
        expect(result, isA<Success<SampleEntity>>());
        expect((result as Success).data, tSampleEntity);
        verify(() => mockRemoteDataSource.getSample()).called(1);
        verifyNoMoreInteractions(mockRemoteDataSource);
      },
    );

    test(
      'should return ServerFailure when remote data source throws ServerException',
      () async {
        // Arrange
        const tException = ServerException(message: 'Server error', code: 500);
        when(() => mockRemoteDataSource.getSample()).thenThrow(tException);

        // Act
        final result = await repository.getSample();

        // Assert
        expect(result, isA<FailureResult<SampleEntity>>());
        final failure = (result as FailureResult).failure;
        expect(failure, isA<ServerFailure>());
        expect(failure.message, 'Server error');
        expect(failure.code, 500);
        verify(() => mockRemoteDataSource.getSample()).called(1);
        verifyNoMoreInteractions(mockRemoteDataSource);
      },
    );

    test(
      'should return NetworkFailure when remote data source throws NetworkException',
      () async {
        // Arrange
        const tException = NetworkException(message: 'No internet connection');
        when(() => mockRemoteDataSource.getSample()).thenThrow(tException);

        // Act
        final result = await repository.getSample();

        // Assert
        expect(result, isA<FailureResult<SampleEntity>>());
        final failure = (result as FailureResult).failure;
        expect(failure, isA<NetworkFailure>());
        expect(failure.message, 'No internet connection');
        verify(() => mockRemoteDataSource.getSample()).called(1);
        verifyNoMoreInteractions(mockRemoteDataSource);
      },
    );

    test(
      'should return UnknownFailure when remote data source throws unexpected exception',
      () async {
        // Arrange
        when(
          () => mockRemoteDataSource.getSample(),
        ).thenThrow(Exception('Unexpected error'));

        // Act
        final result = await repository.getSample();

        // Assert
        expect(result, isA<FailureResult<SampleEntity>>());
        final failure = (result as FailureResult).failure;
        expect(failure, isA<UnknownFailure>());
        verify(() => mockRemoteDataSource.getSample()).called(1);
        verifyNoMoreInteractions(mockRemoteDataSource);
      },
    );
  });
}
