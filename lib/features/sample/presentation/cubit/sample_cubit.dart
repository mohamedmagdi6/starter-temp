import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../app/core/errors/failure.dart';
import '../../../../app/core/utils/logger.dart';
import '../../../../app/core/utils/result.dart';
import '../../domain/usecases/get_sample_usecase.dart';
import 'sample_state.dart';

/// Cubit for managing Sample feature state
class SampleCubit extends Cubit<SampleState> {
  SampleCubit(this._getSampleUseCase) : super(const SampleInitial());
  final GetSampleUseCase _getSampleUseCase;

  /// Load sample data
  Future<void> loadSample() async {
    try {
      AppLogger.debug('Cubit: Loading sample');
      emit(const SampleLoading());

      final result = await _getSampleUseCase();

      switch (result) {
        case Success(:final data):
          AppLogger.debug('Cubit: Sample loaded successfully');
          emit(SampleLoaded(data));
        case FailureResult(:final failure):
          AppLogger.error('Cubit: Failed to load sample', failure);
          emit(SampleError(failure));
      }
    } catch (e, stackTrace) {
      AppLogger.error('Cubit: Unexpected error', e, stackTrace);
      emit(
        const SampleError(
          UnknownFailure(),
        ),
      );
    }
  }

  /// Refresh sample data
  Future<void> refresh() async {
    await loadSample();
  }
}
