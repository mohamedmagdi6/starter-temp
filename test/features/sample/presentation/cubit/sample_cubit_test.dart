import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:starter_temp/app/config/env.dart';
import 'package:starter_temp/app/config/flavors.dart';
import 'package:starter_temp/app/core/errors/failure.dart';
import 'package:starter_temp/app/core/utils/result.dart';
import 'package:starter_temp/features/sample/domain/entities/sample_entity.dart';
import 'package:starter_temp/features/sample/domain/usecases/get_sample_usecase.dart';
import 'package:starter_temp/features/sample/presentation/cubit/sample_cubit.dart';
import 'package:starter_temp/features/sample/presentation/cubit/sample_state.dart';

class MockGetSampleUseCase extends Mock implements GetSampleUseCase {}

void main() {
  late SampleCubit cubit;
  late MockGetSampleUseCase mockGetSampleUseCase;

  setUpAll(() {
    // Initialize environment for tests
    Env.init(Flavors.dev);
  });

  setUp(() {
    mockGetSampleUseCase = MockGetSampleUseCase();
    cubit = SampleCubit(mockGetSampleUseCase);
  });

  tearDown(() {
    cubit.close();
  });

  group('SampleCubit', () {
    final tSampleEntity = SampleEntity(
      id: '1',
      title: 'Test Sample',
      description: 'Test Description',
      createdAt: DateTime(2024),
    );

    test('initial state should be SampleInitial', () {
      expect(cubit.state, const SampleInitial());
    });

    blocTest<SampleCubit, SampleState>(
      'should emit [SampleLoading, SampleLoaded] when loadSample is successful',
      build: () {
        when(
          () => mockGetSampleUseCase(),
        ).thenAnswer((_) async => Success(tSampleEntity));
        return cubit;
      },
      act: (cubit) => cubit.loadSample(),
      expect: () => [const SampleLoading(), SampleLoaded(tSampleEntity)],
      verify: (_) {
        verify(() => mockGetSampleUseCase()).called(1);
      },
    );

    blocTest<SampleCubit, SampleState>(
      'should emit [SampleLoading, SampleError] when loadSample fails',
      build: () {
        const tFailure = NetworkFailure(message: 'Network error');
        when(
          () => mockGetSampleUseCase(),
        ).thenAnswer((_) async => const FailureResult(tFailure));
        return cubit;
      },
      act: (cubit) => cubit.loadSample(),
      expect: () => [
        const SampleLoading(),
        const SampleError(NetworkFailure(message: 'Network error')),
      ],
      verify: (_) {
        verify(() => mockGetSampleUseCase()).called(1);
      },
    );

    blocTest<SampleCubit, SampleState>(
      'should emit [SampleLoading, SampleLoaded] when refresh is successful',
      build: () {
        when(
          () => mockGetSampleUseCase(),
        ).thenAnswer((_) async => Success(tSampleEntity));
        return cubit;
      },
      act: (cubit) => cubit.refresh(),
      expect: () => [const SampleLoading(), SampleLoaded(tSampleEntity)],
      verify: (_) {
        verify(() => mockGetSampleUseCase()).called(1);
      },
    );
  });
}
